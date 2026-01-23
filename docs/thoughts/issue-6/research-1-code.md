---
issue_number: 6
issue_title: "Implement HMAC-SHA256 API Authentication for Second Party Integration"
date: 2026-01-23T18:00:00+09:00
git_commit: 9b8ffcb40e9d33e4f7db635f81f59c1b0d23bc3a
branch: feature/rails-api-scaffold
repository: iida-sample-api
research_type: code
status: complete
---

# Code Research: Implement HMAC-SHA256 API Authentication for Second Party Integration

**Issue**: #6 - [Implement HMAC-SHA256 API Authentication for Second Party Integration](https://github.com/RyushiShiohama/iida-sample-api/issues/6)
**Date**: 2026-01-23T18:00:00+09:00
**Git Commit**: 9b8ffcb40e9d33e4f7db635f81f59c1b0d23bc3a
**Branch**: feature/rails-api-scaffold

## Issue Context

### Goal
Implement secure HMAC-SHA256 signature-based API authentication for bidirectional API communication with external partners (Studio Meg).

### Expected Outcome
- All API endpoints require valid authentication headers
- Signature verification rejects invalid/expired requests with 401
- Service can generate valid signatures for outgoing requests

### Scope Hint
- Middleware/Concern: Authentication logic for incoming requests
- Service: Signature generation for outgoing requests
- Config: Environment variable for `SHARED_SECRET`
- Tests: Unit tests for signature generation/verification

## Research Question

Based on the Issue, what existing code, patterns, and constraints are relevant to achieving the Goal?

## Summary

This is a fresh Rails 7.2 API scaffold with minimal existing code. The codebase provides a clean foundation for implementing HMAC authentication using Rails conventions:

1. **Controller Concerns** - Empty `app/controllers/concerns/` directory available for authentication logic
2. **No Services Directory** - Will need to create `app/services/` for signature generation service
3. **API-only Mode** - `config.api_only = true` means lighter middleware stack
4. **Ruby Standard Library** - `OpenSSL::HMAC` and `OpenSSL::Digest` available for cryptographic operations
5. **Rails Security Utils** - `ActiveSupport::SecurityUtils.secure_compare` available for constant-time comparison

## Detailed Findings

### ApplicationController (`app/controllers/application_controller.rb:1-2`)

```ruby
class ApplicationController < ActionController::API
end
```

- Inherits from `ActionController::API` (not `ActionController::Base`)
- Provides a clean base for adding authentication via `before_action`
- Authentication concern can be included here to protect all endpoints

### Controller Concerns Directory (`app/controllers/concerns/`)

- Empty directory with `.keep` file
- Standard Rails location for shared controller logic
- Authentication concern should be placed here: `app/controllers/concerns/api_authenticatable.rb`

### No Services Directory

- `app/services/` does not exist
- Need to create this directory for signature generation service
- Recommended structure:
  - `app/services/signature_service.rb` - Main signature generation/verification logic
  - Or `app/services/hmac/` namespace for related classes

### Configuration (`config/application.rb:27-30`)

```ruby
# Only loads a smaller set of middleware suitable for API only apps.
config.api_only = true
```

- API-only mode reduces middleware stack
- Can add custom middleware via `config.middleware.insert_before` or `config.middleware.use`
- For this implementation, controller concern with `before_action` is simpler than middleware

### CORS Initializer Pattern (`config/initializers/cors.rb`)

- Shows middleware insertion pattern (commented out):
  ```ruby
  # Rails.application.config.middleware.insert_before 0, Rack::Cors do
  ```
- Can follow similar pattern if middleware approach is preferred
- However, controller concern is more Rails-idiomatic for this use case

### Routes (`config/routes.rb`)

- Only health check endpoint exists: `get "up" => "rails/health#show"`
- Health check should probably bypass authentication
- API routes will need to be added under versioned namespace (e.g., `/api/v1/`)

### Test Setup (`test/test_helper.rb`)

- Standard Rails test helper with parallel test execution
- Fixtures enabled
- Will need to add:
  - Test helpers for generating valid signatures
  - Fixtures or factories for test data

### Gemfile Dependencies

- No existing authentication gems
- Required Ruby standard library modules are available:
  - `OpenSSL::HMAC` - HMAC calculation
  - `OpenSSL::Digest::SHA256` - SHA-256 hashing
  - `Base64` - Base64 encoding
- `ActiveSupport::SecurityUtils.secure_compare` - Built into Rails for timing-attack-safe comparison

## Code References

- `app/controllers/application_controller.rb:1-2` - Base API controller
- `app/controllers/concerns/.keep` - Empty concerns directory
- `config/application.rb:30` - API-only mode configuration
- `config/initializers/cors.rb:8` - Middleware insertion pattern example
- `config/routes.rb:6` - Health check route (should bypass auth)
- `test/test_helper.rb:1-15` - Test configuration

## Existing Implementation Patterns

### Rails Conventions for This Use Case

1. **Controller Concern Pattern**:
   ```ruby
   # app/controllers/concerns/api_authenticatable.rb
   module ApiAuthenticatable
     extend ActiveSupport::Concern

     included do
       before_action :authenticate_request!
     end

     private

     def authenticate_request!
       # verification logic
     end
   end
   ```

2. **Service Object Pattern**:
   ```ruby
   # app/services/signature_service.rb
   class SignatureService
     def self.generate(...)
     end

     def self.verify(...)
     end
   end
   ```

3. **Configuration via Environment Variables**:
   ```ruby
   # Access in code
   ENV.fetch('SHARED_SECRET')

   # Or via Rails credentials
   Rails.application.credentials.shared_secret
   ```

### Ruby Standard Library for Cryptographic Operations

```ruby
# HMAC-SHA256 signature generation
require 'openssl'
require 'base64'

signing_string = "GET\n/api/v1/test\n\n2026-01-23T10:00:00+09:00\ne3b0c44..."
secret = ENV.fetch('SHARED_SECRET')

signature_raw = OpenSSL::HMAC.digest('SHA256', secret, signing_string)
signature_b64 = Base64.strict_encode64(signature_raw)

# SHA-256 hash of body
body_hash = OpenSSL::Digest::SHA256.hexdigest(body_string)

# Constant-time comparison (prevents timing attacks)
ActiveSupport::SecurityUtils.secure_compare(expected, actual)
```

## Constraints and Risks

### Constraints

1. **Timestamp Tolerance**: ±300 seconds requires accurate server time (NTP sync recommended)
2. **Body Hash**: Must hash exact byte sequence of request body (no JSON normalization)
3. **Query String Canonicalization**: Must sort parameters consistently
4. **Trailing Slash**: Path normalization must be consistent between sender/receiver

### Risks

1. **Secret Key Management**: Must ensure `SHARED_SECRET` is never committed to repository
2. **Timing Attacks**: Must use constant-time comparison for signature verification
3. **Error Message Leakage**: Must return generic 401 errors (no detailed failure reasons)
4. **Clock Skew**: Server time differences could cause legitimate requests to fail

## Historical Context (from docs/thoughts/)

No previous research exists for this repository. This is the first feature implementation.

## Open Questions

1. **Health Check**: Should `/up` health check bypass authentication? (Recommended: Yes)
2. **Versioned Routes**: Should authentication be tied to API version namespace?
3. **Logging**: What should be logged for failed authentication attempts? (Security vs debugging)
4. **Rate Limiting**: Should failed auth attempts be rate-limited? (Out of scope for this issue)

## Next Steps

This research is part of the Research Phase. After this:
1. ✅ Review this research with stakeholders
2. ⏭️ External Research is **not needed** - Ruby/Rails has all required cryptographic capabilities
3. ⏭️ Proceed to Plan Phase using `/create_plan_pr`
