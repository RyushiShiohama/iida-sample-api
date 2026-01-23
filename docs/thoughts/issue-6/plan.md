---
issue_number: 6
issue_title: "Implement HMAC-SHA256 API Authentication for Second Party Integration"
issue_url: "https://github.com/RyushiShiohama/iida-sample-api/issues/6"
date: 2026-01-23T18:15:00+09:00
git_commit: 9b8ffcb40e9d33e4f7db635f81f59c1b0d23bc3a
branch: feature/issue-6-hmac-authentication
repository: iida-sample-api
status: draft
---

# Implementation Plan: HMAC-SHA256 API Authentication

**Issue**: #6 - [Implement HMAC-SHA256 API Authentication for Second Party Integration](https://github.com/RyushiShiohama/iida-sample-api/issues/6)
**Date**: 2026-01-23T18:15:00+09:00
**Git Commit**: 9b8ffcb40e9d33e4f7db635f81f59c1b0d23bc3a

## Issue Traceability

### Goal
Implement secure HMAC-SHA256 signature-based API authentication for bidirectional API communication with external partners (Studio Meg).

### Expected Outcome
- All API endpoints require valid authentication headers (`X-Timestamp`, `X-Signature`, `X-Signature-Version`)
- Signature verification rejects invalid/expired requests with 401
- Service can generate valid signatures for outgoing requests
- Shared secret stored via environment variables

### Background / Why
B2B API integration requires mutual authentication to prevent impersonation, tampering, and replay attacks.

### Scope Hint
- Controller Concern for incoming request authentication
- Service for signature generation (outgoing requests)
- Configuration via environment variables
- Unit tests for all components

## Research Summary

### Code Research Findings
- `app/controllers/application_controller.rb:1-2` - Clean API controller base
- `app/controllers/concerns/` - Empty, ready for authentication concern
- `app/services/` - Does not exist, needs creation
- Ruby stdlib provides `OpenSSL::HMAC`, `OpenSSL::Digest`, `Base64`
- Rails provides `ActiveSupport::SecurityUtils.secure_compare`

### External Research Findings
Not required - Ruby/Rails has all necessary cryptographic capabilities.

## Current State Analysis

- Fresh Rails 7.2 API scaffold with no authentication
- No existing services or concerns
- Only `/up` health check route exists
- No API endpoints defined yet

## Desired End State

1. `SignatureService` class handles signature generation and verification
2. `ApiAuthenticatable` concern protects API controllers
3. All API endpoints (except health check) require valid HMAC authentication
4. Generic 401 errors returned for all auth failures
5. Comprehensive test coverage for all scenarios

## What We're NOT Doing

- Key rotation mechanism (manual process per spec)
- Rate limiting for failed auth attempts
- Detailed error messages (security requirement)
- Outgoing HTTP client implementation (service only generates signatures)
- Logging infrastructure (basic Rails logger only)

## Implementation Approach

### Selected Approach: Controller Concern + Service Object

**Reasoning:**
- Controller concern is Rails-idiomatic for cross-cutting authentication
- Service object provides reusable signature logic for both directions
- Simpler than middleware, easier to test, easier to bypass for specific routes

### Trade-offs Considered

**Option A**: Rack Middleware
- Pros: Runs before Rails, can protect all routes uniformly
- Cons: Harder to bypass for health checks, less Rails-idiomatic
- Decision: Not selected - too low-level for this use case

**Option B**: Controller Concern + Service (Selected)
- Pros: Rails-idiomatic, easy to test, flexible bypass with `skip_before_action`
- Cons: Must remember to include concern in controllers
- Decision: Selected - best fit for Rails API

## Step Breakdown

**CRITICAL**: 1 step = 1 commit. Each step must pass automated verification before proceeding.

---

### Step 1: Create SignatureService for signature generation and verification

**Purpose**: Core cryptographic logic for HMAC-SHA256 signatures

**Changes Required**:

#### File: `app/services/signature_service.rb` (new)
**Changes**: Create service with `generate` and `verify` class methods

```ruby
class SignatureService
  ALGORITHM = 'SHA256'
  SIGNATURE_VERSION = 'v1'
  TIMESTAMP_TOLERANCE = 300 # seconds

  class << self
    def generate(method:, path:, query_params: {}, timestamp:, body: '')
      signing_string = build_signing_string(method, path, query_params, timestamp, body)
      signature_raw = OpenSSL::HMAC.digest(ALGORITHM, shared_secret, signing_string)
      Base64.strict_encode64(signature_raw)
    end

    def verify(method:, path:, query_params: {}, timestamp:, body: '', signature:, signature_version:)
      return false unless signature_version == SIGNATURE_VERSION
      return false unless timestamp_valid?(timestamp)

      expected = generate(method: method, path: path, query_params: query_params, timestamp: timestamp, body: body)
      ActiveSupport::SecurityUtils.secure_compare(expected, signature)
    end

    private

    def shared_secret
      ENV.fetch('SHARED_SECRET') { raise 'SHARED_SECRET environment variable not set' }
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
      return '' if params.empty?
      params.sort.map { |k, v| "#{k}=#{v}" }.join('&')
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
```

**Dependencies**: None

**Success Criteria**:

#### Automated Verification:
- [ ] `bin/rails runner "SignatureService"` loads without error
- [ ] `bin/rubocop app/services/` passes

#### Manual Verification:
- [ ] Service class is autoloaded by Rails

---

### Step 2: Add unit tests for SignatureService

**Purpose**: Comprehensive test coverage for signature generation and verification

**Changes Required**:

#### File: `test/services/signature_service_test.rb` (new)
**Changes**: Create test cases for all scenarios

```ruby
require "test_helper"

class SignatureServiceTest < ActiveSupport::TestCase
  setup do
    ENV['SHARED_SECRET'] = 'test-secret-key-for-testing'
    @timestamp = Time.current.iso8601
  end

  teardown do
    ENV.delete('SHARED_SECRET')
  end

  # Generation tests
  test "generates consistent signature for same inputs" do
    sig1 = SignatureService.generate(method: 'GET', path: '/api/v1/test', timestamp: @timestamp)
    sig2 = SignatureService.generate(method: 'GET', path: '/api/v1/test', timestamp: @timestamp)
    assert_equal sig1, sig2
  end

  test "generates different signatures for different methods" do
    sig_get = SignatureService.generate(method: 'GET', path: '/api/v1/test', timestamp: @timestamp)
    sig_post = SignatureService.generate(method: 'POST', path: '/api/v1/test', timestamp: @timestamp)
    assert_not_equal sig_get, sig_post
  end

  test "generates base64 encoded signature" do
    signature = SignatureService.generate(method: 'GET', path: '/api/v1/test', timestamp: @timestamp)
    assert_nothing_raised { Base64.strict_decode64(signature) }
  end

  # Verification tests
  test "verify returns true for valid signature" do
    signature = SignatureService.generate(method: 'GET', path: '/api/v1/test', timestamp: @timestamp)
    assert SignatureService.verify(
      method: 'GET', path: '/api/v1/test', timestamp: @timestamp,
      signature: signature, signature_version: 'v1'
    )
  end

  test "verify returns false for invalid signature" do
    assert_not SignatureService.verify(
      method: 'GET', path: '/api/v1/test', timestamp: @timestamp,
      signature: 'invalid-signature', signature_version: 'v1'
    )
  end

  test "verify returns false for wrong signature version" do
    signature = SignatureService.generate(method: 'GET', path: '/api/v1/test', timestamp: @timestamp)
    assert_not SignatureService.verify(
      method: 'GET', path: '/api/v1/test', timestamp: @timestamp,
      signature: signature, signature_version: 'v2'
    )
  end

  test "verify returns false for expired timestamp" do
    old_timestamp = (Time.current - 400).iso8601
    signature = SignatureService.generate(method: 'GET', path: '/api/v1/test', timestamp: old_timestamp)
    assert_not SignatureService.verify(
      method: 'GET', path: '/api/v1/test', timestamp: old_timestamp,
      signature: signature, signature_version: 'v1'
    )
  end

  test "verify returns false for invalid timestamp format" do
    assert_not SignatureService.verify(
      method: 'GET', path: '/api/v1/test', timestamp: 'invalid-timestamp',
      signature: 'any', signature_version: 'v1'
    )
  end

  # Query string tests
  test "canonicalizes query params alphabetically" do
    sig1 = SignatureService.generate(method: 'GET', path: '/test', query_params: { 'b' => '2', 'a' => '1' }, timestamp: @timestamp)
    sig2 = SignatureService.generate(method: 'GET', path: '/test', query_params: { 'a' => '1', 'b' => '2' }, timestamp: @timestamp)
    assert_equal sig1, sig2
  end

  # Body hash tests
  test "includes body in signature" do
    sig_empty = SignatureService.generate(method: 'POST', path: '/test', timestamp: @timestamp, body: '')
    sig_body = SignatureService.generate(method: 'POST', path: '/test', timestamp: @timestamp, body: '{"key":"value"}')
    assert_not_equal sig_empty, sig_body
  end

  # Error handling tests
  test "raises error when SHARED_SECRET not set" do
    ENV.delete('SHARED_SECRET')
    assert_raises(RuntimeError) { SignatureService.generate(method: 'GET', path: '/test', timestamp: @timestamp) }
  end
end
```

**Dependencies**: Step 1

**Success Criteria**:

#### Automated Verification:
- [ ] `bin/rails test test/services/signature_service_test.rb` passes (all tests green)
- [ ] `bin/rubocop test/services/` passes

---

### Step 3: Create ApiAuthenticatable concern for controller authentication

**Purpose**: Reusable authentication logic for API controllers

**Changes Required**:

#### File: `app/controllers/concerns/api_authenticatable.rb` (new)
**Changes**: Create concern with `before_action` and verification logic

```ruby
module ApiAuthenticatable
  extend ActiveSupport::Concern

  included do
    before_action :authenticate_request!
  end

  private

  def authenticate_request!
    unless valid_signature?
      render json: { error: 'Unauthorized' }, status: :unauthorized
    end
  end

  def valid_signature?
    return false unless required_headers_present?

    SignatureService.verify(
      method: request.method,
      path: request.path,
      query_params: request.query_parameters,
      timestamp: request.headers['X-Timestamp'],
      body: request.raw_post,
      signature: request.headers['X-Signature'],
      signature_version: request.headers['X-Signature-Version']
    )
  end

  def required_headers_present?
    request.headers['X-Timestamp'].present? &&
      request.headers['X-Signature'].present? &&
      request.headers['X-Signature-Version'].present?
  end
end
```

**Dependencies**: Step 1

**Success Criteria**:

#### Automated Verification:
- [ ] `bin/rails runner "ApiAuthenticatable"` loads without error
- [ ] `bin/rubocop app/controllers/concerns/` passes

---

### Step 4: Create test API controller and routes for integration testing

**Purpose**: Enable end-to-end testing of authentication flow

**Changes Required**:

#### File: `app/controllers/api/v1/base_controller.rb` (new)
**Changes**: Create namespaced base controller with authentication

```ruby
module Api
  module V1
    class BaseController < ApplicationController
      include ApiAuthenticatable
    end
  end
end
```

#### File: `app/controllers/api/v1/health_controller.rb` (new)
**Changes**: Create test endpoint for verification

```ruby
module Api
  module V1
    class HealthController < BaseController
      def show
        render json: { status: 'ok', timestamp: Time.current.iso8601 }
      end
    end
  end
end
```

#### File: `config/routes.rb`
**Changes**: Add API v1 namespace with health endpoint

```ruby
Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      get 'health', to: 'health#show'
    end
  end
end
```

**Dependencies**: Step 3

**Success Criteria**:

#### Automated Verification:
- [ ] `bin/rails routes | grep api` shows `/api/v1/health` route
- [ ] `bin/rubocop app/controllers/api/` passes

---

### Step 5: Add integration tests for API authentication

**Purpose**: Verify end-to-end authentication flow

**Changes Required**:

#### File: `test/controllers/api/v1/health_controller_test.rb` (new)
**Changes**: Create integration tests for auth scenarios

```ruby
require "test_helper"

class Api::V1::HealthControllerTest < ActionDispatch::IntegrationTest
  setup do
    ENV['SHARED_SECRET'] = 'test-secret-key-for-testing'
  end

  teardown do
    ENV.delete('SHARED_SECRET')
  end

  test "returns 401 without authentication headers" do
    get api_v1_health_url
    assert_response :unauthorized
    assert_equal({ 'error' => 'Unauthorized' }, JSON.parse(response.body))
  end

  test "returns 401 with missing X-Signature header" do
    get api_v1_health_url, headers: {
      'X-Timestamp' => Time.current.iso8601,
      'X-Signature-Version' => 'v1'
    }
    assert_response :unauthorized
  end

  test "returns 401 with invalid signature" do
    get api_v1_health_url, headers: {
      'X-Timestamp' => Time.current.iso8601,
      'X-Signature' => 'invalid-signature',
      'X-Signature-Version' => 'v1'
    }
    assert_response :unauthorized
  end

  test "returns 401 with expired timestamp" do
    timestamp = (Time.current - 400).iso8601
    signature = SignatureService.generate(
      method: 'GET',
      path: '/api/v1/health',
      timestamp: timestamp
    )

    get api_v1_health_url, headers: {
      'X-Timestamp' => timestamp,
      'X-Signature' => signature,
      'X-Signature-Version' => 'v1'
    }
    assert_response :unauthorized
  end

  test "returns 200 with valid authentication" do
    timestamp = Time.current.iso8601
    signature = SignatureService.generate(
      method: 'GET',
      path: '/api/v1/health',
      timestamp: timestamp
    )

    get api_v1_health_url, headers: {
      'X-Timestamp' => timestamp,
      'X-Signature' => signature,
      'X-Signature-Version' => 'v1'
    }
    assert_response :success
    assert_equal 'ok', JSON.parse(response.body)['status']
  end
end
```

**Dependencies**: Step 4

**Success Criteria**:

#### Automated Verification:
- [ ] `bin/rails test test/controllers/api/v1/health_controller_test.rb` passes
- [ ] `bin/rubocop test/controllers/` passes

---

### Step 6: Add environment configuration and documentation

**Purpose**: Document setup and provide example configuration

**Changes Required**:

#### File: `.env.example` (new)
**Changes**: Create example environment file

```
# HMAC Authentication
# Generate a secure secret: rails secret
SHARED_SECRET=your-secure-shared-secret-here
```

#### File: `README.md`
**Changes**: Add authentication documentation section

Add section documenting:
- Required environment variables
- Header requirements
- Signature generation algorithm
- Example request

**Dependencies**: Step 5

**Success Criteria**:

#### Automated Verification:
- [ ] `.env.example` file exists
- [ ] `bin/rails test` all tests pass
- [ ] `bin/rubocop` passes

---

## Risk & Unverified Items

1. **Query String Edge Cases**: Multi-value params, URL encoding variations
2. **Body Encoding**: Ensure raw body bytes match between sender/receiver
3. **Time Zone Handling**: Verify ISO8601 parsing handles JST correctly

## Validation Strategy

### Step Validation
Each step validated by its automated verification commands before proceeding.

### Global Validation (After All Steps)
- [ ] Requirements met: All acceptance criteria from issue #6 checked
- [ ] All tests pass: `bin/rails test`
- [ ] Linting passes: `bin/rubocop`
- [ ] Manual test: cURL request with valid signature returns 200
- [ ] Manual test: cURL request with invalid signature returns 401
- [ ] Security: No detailed error messages exposed

## Testing Strategy

### Unit Tests:
- `SignatureService.generate` - all input variations
- `SignatureService.verify` - valid, invalid, expired scenarios

### Integration Tests:
- Missing headers → 401
- Invalid signature → 401
- Expired timestamp → 401
- Valid authentication → 200

### Manual Testing Steps:
1. Set `SHARED_SECRET` environment variable
2. Generate signature using service
3. Send cURL request with headers
4. Verify 200 response
5. Modify signature, verify 401 response

## Rollback Plan

Each step is a separate commit. Rollback by:
1. `git revert <commit-hash>` for specific step
2. Or `git reset --hard` to pre-implementation state

## References

- Issue: #6 - [Implement HMAC-SHA256 API Authentication](https://github.com/RyushiShiohama/iida-sample-api/issues/6)
- Code Research: `docs/thoughts/issue-6/research-1-code.md`
- Ruby OpenSSL docs: https://ruby-doc.org/stdlib/libdoc/openssl/rdoc/OpenSSL/HMAC.html
