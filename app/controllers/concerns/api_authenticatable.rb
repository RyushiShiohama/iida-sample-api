# frozen_string_literal: true

module ApiAuthenticatable
  extend ActiveSupport::Concern

  included do
    before_action :authenticate_request!
  end

  private

  def authenticate_request!
    render json: { error: "Unauthorized" }, status: :unauthorized unless valid_signature?
  end

  def valid_signature?
    return false unless required_headers_present?

    SignatureService.verify(
      method: request.method,
      path: request.path,
      query_params: request.query_parameters,
      timestamp: request.headers["X-Timestamp"],
      body: request.raw_post,
      signature: request.headers["X-Signature"],
      signature_version: request.headers["X-Signature-Version"]
    )
  end

  def required_headers_present?
    request.headers["X-Timestamp"].present? &&
      request.headers["X-Signature"].present? &&
      request.headers["X-Signature-Version"].present?
  end
end
