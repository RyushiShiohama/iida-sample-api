# Iida Sample API

Rails 7.2 API with HMAC-SHA256 authentication for secure B2B integrations.

## Requirements

- Ruby 3.3.0
- PostgreSQL 16
- Docker (for local PostgreSQL)

## Setup

```bash
# Start PostgreSQL
docker compose up -d

# Install dependencies
bundle install

# Setup database
bin/rails db:create db:migrate

# Set environment variables
cp .env.example .env
# Edit .env and set SHARED_SECRET

# Run server
bin/rails server
```

## API Authentication

All API endpoints require HMAC-SHA256 signature authentication.

### Required Headers

| Header | Required | Description |
|--------|----------|-------------|
| `X-Timestamp` | ✅ | Request timestamp (ISO8601, JST) |
| `X-Signature` | ✅ | HMAC-SHA256 signature (Base64) |
| `X-Signature-Version` | ✅ | Fixed: `v1` |

### Timestamp Format

```
2026-01-23T10:23:45+09:00
```

### Signature Generation

1. Build signing string:
```
HTTP_METHOD + "\n" +
REQUEST_PATH + "\n" +
CANONICAL_QUERY + "\n" +
X-TIMESTAMP + "\n" +
BODY_SHA256_HEX
```

2. Generate signature:
```
signature = Base64(HMAC-SHA256(shared_secret, signing_string))
```

### Rules

- **HTTP_METHOD**: Uppercase (GET, POST, PUT, PATCH, DELETE)
- **REQUEST_PATH**: Path only (e.g., `/api/v1/health`)
- **CANONICAL_QUERY**: Sorted by key, empty string if none
- **BODY_SHA256_HEX**: SHA-256 of body (hex, lowercase)
- **Timestamp tolerance**: ±300 seconds (5 minutes)

### Example Request

```bash
# Generate signature (example with Ruby)
timestamp=$(date -u +"%Y-%m-%dT%H:%M:%S+09:00")

# Request with valid headers
curl -X GET http://localhost:3000/api/v1/health \
  -H "X-Timestamp: $timestamp" \
  -H "X-Signature: <generated-signature>" \
  -H "X-Signature-Version: v1"
```

### Error Response

All authentication failures return:
```json
{"error": "Unauthorized"}
```

## Testing

```bash
# Run all tests
bin/rails test

# Run specific test file
bin/rails test test/services/signature_service_test.rb

# Run with coverage
bin/rails test
```

## Linting

```bash
bin/rubocop
```

## API Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | `/up` | Health check (no auth required) |
| GET | `/api/v1/health` | API health check (auth required) |
