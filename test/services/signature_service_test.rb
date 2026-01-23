# frozen_string_literal: true

require "test_helper"

class SignatureServiceTest < ActiveSupport::TestCase
  setup do
    ENV["SHARED_SECRET"] = "test-secret-key-for-testing"
    @timestamp = Time.current.iso8601
  end

  teardown do
    ENV.delete("SHARED_SECRET")
  end

  # Generation tests
  test "generates consistent signature for same inputs" do
    sig1 = SignatureService.generate(method: "GET", path: "/api/v1/test", timestamp: @timestamp)
    sig2 = SignatureService.generate(method: "GET", path: "/api/v1/test", timestamp: @timestamp)
    assert_equal sig1, sig2
  end

  test "generates different signatures for different methods" do
    sig_get = SignatureService.generate(method: "GET", path: "/api/v1/test", timestamp: @timestamp)
    sig_post = SignatureService.generate(method: "POST", path: "/api/v1/test", timestamp: @timestamp)
    assert_not_equal sig_get, sig_post
  end

  test "generates different signatures for different paths" do
    sig1 = SignatureService.generate(method: "GET", path: "/api/v1/test", timestamp: @timestamp)
    sig2 = SignatureService.generate(method: "GET", path: "/api/v1/other", timestamp: @timestamp)
    assert_not_equal sig1, sig2
  end

  test "generates base64 encoded signature" do
    signature = SignatureService.generate(method: "GET", path: "/api/v1/test", timestamp: @timestamp)
    assert_nothing_raised { Base64.strict_decode64(signature) }
  end

  # Verification tests
  test "verify returns true for valid signature" do
    signature = SignatureService.generate(method: "GET", path: "/api/v1/test", timestamp: @timestamp)
    assert SignatureService.verify(
      method: "GET", path: "/api/v1/test", timestamp: @timestamp,
      signature: signature, signature_version: "v1"
    )
  end

  test "verify returns false for invalid signature" do
    assert_not SignatureService.verify(
      method: "GET", path: "/api/v1/test", timestamp: @timestamp,
      signature: "invalid-signature", signature_version: "v1"
    )
  end

  test "verify returns false for wrong signature version" do
    signature = SignatureService.generate(method: "GET", path: "/api/v1/test", timestamp: @timestamp)
    assert_not SignatureService.verify(
      method: "GET", path: "/api/v1/test", timestamp: @timestamp,
      signature: signature, signature_version: "v2"
    )
  end

  test "verify returns false for expired timestamp" do
    old_timestamp = (Time.current - 400).iso8601
    signature = SignatureService.generate(method: "GET", path: "/api/v1/test", timestamp: old_timestamp)
    assert_not SignatureService.verify(
      method: "GET", path: "/api/v1/test", timestamp: old_timestamp,
      signature: signature, signature_version: "v1"
    )
  end

  test "verify returns true for timestamp within tolerance" do
    recent_timestamp = (Time.current - 200).iso8601
    signature = SignatureService.generate(method: "GET", path: "/api/v1/test", timestamp: recent_timestamp)
    assert SignatureService.verify(
      method: "GET", path: "/api/v1/test", timestamp: recent_timestamp,
      signature: signature, signature_version: "v1"
    )
  end

  test "verify returns false for invalid timestamp format" do
    assert_not SignatureService.verify(
      method: "GET", path: "/api/v1/test", timestamp: "invalid-timestamp",
      signature: "any", signature_version: "v1"
    )
  end

  # Query string tests
  test "canonicalizes query params alphabetically" do
    sig1 = SignatureService.generate(
      method: "GET", path: "/test",
      query_params: { "b" => "2", "a" => "1" }, timestamp: @timestamp
    )
    sig2 = SignatureService.generate(
      method: "GET", path: "/test",
      query_params: { "a" => "1", "b" => "2" }, timestamp: @timestamp
    )
    assert_equal sig1, sig2
  end

  test "handles empty query params" do
    sig1 = SignatureService.generate(method: "GET", path: "/test", query_params: {}, timestamp: @timestamp)
    sig2 = SignatureService.generate(method: "GET", path: "/test", query_params: nil, timestamp: @timestamp)
    assert_equal sig1, sig2
  end

  # Body hash tests
  test "includes body in signature" do
    sig_empty = SignatureService.generate(method: "POST", path: "/test", timestamp: @timestamp, body: "")
    sig_body = SignatureService.generate(method: "POST", path: "/test", timestamp: @timestamp, body: '{"key":"value"}')
    assert_not_equal sig_empty, sig_body
  end

  test "same body produces same signature" do
    body = '{"key":"value"}'
    sig1 = SignatureService.generate(method: "POST", path: "/test", timestamp: @timestamp, body: body)
    sig2 = SignatureService.generate(method: "POST", path: "/test", timestamp: @timestamp, body: body)
    assert_equal sig1, sig2
  end

  # Error handling tests
  test "raises error when SHARED_SECRET not set" do
    ENV.delete("SHARED_SECRET")
    assert_raises(RuntimeError) do
      SignatureService.generate(method: "GET", path: "/test", timestamp: @timestamp)
    end
  end
end
