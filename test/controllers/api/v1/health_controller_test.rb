# frozen_string_literal: true

require "test_helper"

class Api::V1::HealthControllerTest < ActionDispatch::IntegrationTest
  setup do
    ENV["SHARED_SECRET"] = "test-secret-key-for-testing"
  end

  teardown do
    ENV.delete("SHARED_SECRET")
  end

  test "returns 401 without authentication headers" do
    get api_v1_health_url
    assert_response :unauthorized
    assert_equal({ "error" => "Unauthorized" }, response.parsed_body)
  end

  test "returns 401 with missing X-Signature header" do
    get api_v1_health_url, headers: {
      "X-Timestamp" => Time.current.iso8601,
      "X-Signature-Version" => "v1"
    }
    assert_response :unauthorized
  end

  test "returns 401 with missing X-Timestamp header" do
    get api_v1_health_url, headers: {
      "X-Signature" => "some-signature",
      "X-Signature-Version" => "v1"
    }
    assert_response :unauthorized
  end

  test "returns 401 with missing X-Signature-Version header" do
    get api_v1_health_url, headers: {
      "X-Timestamp" => Time.current.iso8601,
      "X-Signature" => "some-signature"
    }
    assert_response :unauthorized
  end

  test "returns 401 with invalid signature" do
    get api_v1_health_url, headers: {
      "X-Timestamp" => Time.current.iso8601,
      "X-Signature" => "invalid-signature",
      "X-Signature-Version" => "v1"
    }
    assert_response :unauthorized
  end

  test "returns 401 with wrong signature version" do
    timestamp = Time.current.iso8601
    signature = SignatureService.generate(
      method: "GET",
      path: "/api/v1/health",
      timestamp: timestamp
    )

    get api_v1_health_url, headers: {
      "X-Timestamp" => timestamp,
      "X-Signature" => signature,
      "X-Signature-Version" => "v2"
    }
    assert_response :unauthorized
  end

  test "returns 401 with expired timestamp" do
    timestamp = (Time.current - 400).iso8601
    signature = SignatureService.generate(
      method: "GET",
      path: "/api/v1/health",
      timestamp: timestamp
    )

    get api_v1_health_url, headers: {
      "X-Timestamp" => timestamp,
      "X-Signature" => signature,
      "X-Signature-Version" => "v1"
    }
    assert_response :unauthorized
  end

  test "returns 200 with valid authentication" do
    timestamp = Time.current.iso8601
    signature = SignatureService.generate(
      method: "GET",
      path: "/api/v1/health",
      timestamp: timestamp
    )

    get api_v1_health_url, headers: {
      "X-Timestamp" => timestamp,
      "X-Signature" => signature,
      "X-Signature-Version" => "v1"
    }
    assert_response :success
    assert_equal "ok", response.parsed_body["status"]
  end

  test "returns 200 with valid authentication using recent timestamp" do
    timestamp = (Time.current - 100).iso8601
    signature = SignatureService.generate(
      method: "GET",
      path: "/api/v1/health",
      timestamp: timestamp
    )

    get api_v1_health_url, headers: {
      "X-Timestamp" => timestamp,
      "X-Signature" => signature,
      "X-Signature-Version" => "v1"
    }
    assert_response :success
  end

  test "returns consistent error format for all auth failures" do
    # Test that all auth failures return the same generic error
    get api_v1_health_url
    assert_equal({ "error" => "Unauthorized" }, response.parsed_body)

    get api_v1_health_url, headers: { "X-Timestamp" => "invalid" }
    assert_equal({ "error" => "Unauthorized" }, response.parsed_body)

    get api_v1_health_url, headers: {
      "X-Timestamp" => Time.current.iso8601,
      "X-Signature" => "wrong",
      "X-Signature-Version" => "v1"
    }
    assert_equal({ "error" => "Unauthorized" }, response.parsed_body)
  end
end
