# frozen_string_literal: true

class SignatureService
  ALGORITHM = "SHA256"
  SIGNATURE_VERSION = "v1"
  TIMESTAMP_TOLERANCE = 300 # seconds

  class << self
    def generate(method:, path:, query_params: {}, timestamp:, body: "")
      signing_string = build_signing_string(method, path, query_params, timestamp, body)
      signature_raw = OpenSSL::HMAC.digest(ALGORITHM, shared_secret, signing_string)
      Base64.strict_encode64(signature_raw)
    end

    def verify(method:, path:, query_params: {}, timestamp:, body: "", signature:, signature_version:)
      return false unless signature_version == SIGNATURE_VERSION
      return false unless timestamp_valid?(timestamp)

      expected = generate(method: method, path: path, query_params: query_params, timestamp: timestamp, body: body)
      ActiveSupport::SecurityUtils.secure_compare(expected, signature)
    end

    private

    def shared_secret
      ENV.fetch("SHARED_SECRET") { raise "SHARED_SECRET environment variable not set" }
    end

    def build_signing_string(method, path, query_params, timestamp, body)
      [
        method.to_s.upcase,
        path,
        canonicalize_query(query_params),
        timestamp,
        body_hash(body)
      ].join("\n")
    end

    def canonicalize_query(params)
      return "" if params.nil? || params.empty?

      params.sort.map { |k, v| "#{k}=#{v}" }.join("&")
    end

    def body_hash(body)
      OpenSSL::Digest::SHA256.hexdigest(body.to_s)
    end

    def timestamp_valid?(timestamp)
      request_time = Time.iso8601(timestamp)
      (Time.current - request_time).abs <= TIMESTAMP_TOLERANCE
    rescue ArgumentError
      false
    end
  end
end
