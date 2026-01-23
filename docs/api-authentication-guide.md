# API認証ガイド（スタジオメグ様向け）

## 概要

本ドキュメントは、弊社APIとの連携における認証方式の実装・検証ガイドです。

## テスト環境

| 項目 | 値 |
|------|-----|
| Base URL | `https://iida-sample-api-e382206bdfae.herokuapp.com` |
| テストエンドポイント | `GET /api/v1/health` |
| 認証方式 | HMAC-SHA256署名 |

---

## 必須ヘッダー

すべてのAPIリクエストに以下のヘッダーを付与してください。

| ヘッダー名 | 必須 | 説明 |
|-----------|------|------|
| `X-Timestamp` | ✅ | リクエスト生成時刻（ISO8601, JST） |
| `X-Signature` | ✅ | HMAC-SHA256署名（Base64） |
| `X-Signature-Version` | ✅ | 固定値: `v1` |

---

## 署名生成手順

### Step 1: Signing String の生成

以下の順序で改行（`\n`）区切りの文字列を生成します。

```
HTTP_METHOD + "\n" +
REQUEST_PATH + "\n" +
CANONICAL_QUERY + "\n" +
X-TIMESTAMP + "\n" +
BODY_SHA256_HEX
```

#### 各要素の仕様

| 要素 | 説明 | 例 |
|------|------|-----|
| HTTP_METHOD | 大文字 | `GET`, `POST` |
| REQUEST_PATH | パスのみ（スキーム・ホスト除く） | `/api/v1/health` |
| CANONICAL_QUERY | クエリパラメータ（キー昇順でソート）、なければ空文字 | `a=1&b=2` または `` |
| X-TIMESTAMP | ISO8601形式（JSTオフセット付き） | `2026-01-23T18:30:00+09:00` |
| BODY_SHA256_HEX | リクエストボディのSHA-256ハッシュ（小文字hex） | 下記参照 |

#### BODY_SHA256_HEX について

- ボディがある場合: ボディのバイト列をSHA-256でハッシュし、小文字hexで表現
- ボディがない場合（GET等）: 空文字のSHA-256ハッシュを使用
  ```
  e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  ```

### Step 2: 署名の計算

```
signature_raw = HMAC-SHA256(SHARED_SECRET, signing_string)
X-Signature = Base64(signature_raw)
```

---

## 実装例

### Ruby

```ruby
require 'openssl'
require 'base64'
require 'net/http'
require 'time'

SHARED_SECRET = 'your-shared-secret-here'
BASE_URL = 'https://iida-sample-api-e382206bdfae.herokuapp.com'

def generate_signature(method:, path:, query_params: {}, timestamp:, body: '')
  # Canonicalize query string
  canonical_query = query_params.empty? ? '' : query_params.sort.map { |k, v| "#{k}=#{v}" }.join('&')

  # Calculate body hash
  body_hash = OpenSSL::Digest::SHA256.hexdigest(body.to_s)

  # Build signing string
  signing_string = [
    method.upcase,
    path,
    canonical_query,
    timestamp,
    body_hash
  ].join("\n")

  # Generate signature
  signature_raw = OpenSSL::HMAC.digest('SHA256', SHARED_SECRET, signing_string)
  Base64.strict_encode64(signature_raw)
end

# テストリクエスト
timestamp = Time.now.iso8601
signature = generate_signature(
  method: 'GET',
  path: '/api/v1/health',
  timestamp: timestamp
)

uri = URI("#{BASE_URL}/api/v1/health")
http = Net::HTTP.new(uri.host, uri.port)
http.use_ssl = true

request = Net::HTTP::Get.new(uri)
request['X-Timestamp'] = timestamp
request['X-Signature'] = signature
request['X-Signature-Version'] = 'v1'

response = http.request(request)
puts "Status: #{response.code}"
puts "Body: #{response.body}"
```

### Python

```python
import hmac
import hashlib
import base64
import requests
from datetime import datetime, timezone, timedelta

SHARED_SECRET = 'your-shared-secret-here'
BASE_URL = 'https://iida-sample-api-e382206bdfae.herokuapp.com'

def generate_signature(method, path, query_params=None, timestamp='', body=''):
    # Canonicalize query string
    if query_params:
        canonical_query = '&'.join(f'{k}={v}' for k, v in sorted(query_params.items()))
    else:
        canonical_query = ''

    # Calculate body hash
    body_hash = hashlib.sha256(body.encode('utf-8')).hexdigest()

    # Build signing string
    signing_string = '\n'.join([
        method.upper(),
        path,
        canonical_query,
        timestamp,
        body_hash
    ])

    # Generate signature
    signature_raw = hmac.new(
        SHARED_SECRET.encode('utf-8'),
        signing_string.encode('utf-8'),
        hashlib.sha256
    ).digest()

    return base64.b64encode(signature_raw).decode('utf-8')

# テストリクエスト
jst = timezone(timedelta(hours=9))
timestamp = datetime.now(jst).strftime('%Y-%m-%dT%H:%M:%S+09:00')

signature = generate_signature(
    method='GET',
    path='/api/v1/health',
    timestamp=timestamp
)

headers = {
    'X-Timestamp': timestamp,
    'X-Signature': signature,
    'X-Signature-Version': 'v1'
}

response = requests.get(f'{BASE_URL}/api/v1/health', headers=headers)
print(f'Status: {response.status_code}')
print(f'Body: {response.text}')
```

### JavaScript (Node.js)

```javascript
const crypto = require('crypto');
const https = require('https');

const SHARED_SECRET = 'your-shared-secret-here';
const BASE_URL = 'iida-sample-api-e382206bdfae.herokuapp.com';

function generateSignature({ method, path, queryParams = {}, timestamp, body = '' }) {
  // Canonicalize query string
  const canonicalQuery = Object.keys(queryParams).length === 0
    ? ''
    : Object.entries(queryParams)
        .sort(([a], [b]) => a.localeCompare(b))
        .map(([k, v]) => `${k}=${v}`)
        .join('&');

  // Calculate body hash
  const bodyHash = crypto.createHash('sha256').update(body).digest('hex');

  // Build signing string
  const signingString = [
    method.toUpperCase(),
    path,
    canonicalQuery,
    timestamp,
    bodyHash
  ].join('\n');

  // Generate signature
  const signatureRaw = crypto.createHmac('sha256', SHARED_SECRET)
    .update(signingString)
    .digest();

  return signatureRaw.toString('base64');
}

// テストリクエスト
const timestamp = new Date().toISOString().replace('Z', '+09:00');
const signature = generateSignature({
  method: 'GET',
  path: '/api/v1/health',
  timestamp: timestamp
});

const options = {
  hostname: BASE_URL,
  port: 443,
  path: '/api/v1/health',
  method: 'GET',
  headers: {
    'X-Timestamp': timestamp,
    'X-Signature': signature,
    'X-Signature-Version': 'v1'
  }
};

const req = https.request(options, (res) => {
  let data = '';
  res.on('data', (chunk) => data += chunk);
  res.on('end', () => {
    console.log(`Status: ${res.statusCode}`);
    console.log(`Body: ${data}`);
  });
});

req.end();
```

### cURL（デバッグ用）

署名を手動で生成した後、以下のようにテストできます：

```bash
curl -X GET "https://iida-sample-api-e382206bdfae.herokuapp.com/api/v1/health" \
  -H "X-Timestamp: 2026-01-23T18:30:00+09:00" \
  -H "X-Signature: YOUR_GENERATED_SIGNATURE_HERE" \
  -H "X-Signature-Version: v1"
```

---

## 期待されるレスポンス

### 認証成功時

```
HTTP/1.1 200 OK
Content-Type: application/json

{"status":"ok","timestamp":"2026-01-23T09:30:00Z"}
```

### 認証失敗時

すべての認証エラーで同一のレスポンスが返されます（セキュリティ上の理由）：

```
HTTP/1.1 401 Unauthorized
Content-Type: application/json

{"error":"Unauthorized"}
```

認証失敗の原因：
- ヘッダーが不足している
- 署名が不正
- タイムスタンプが期限切れ（±5分以外）
- 署名バージョンが不一致

---

## 検証チェックリスト

以下のテストを実施して、実装が正しいことを確認してください。

### ✅ 基本テスト

| # | テスト内容 | 期待結果 |
|---|-----------|----------|
| 1 | ヘッダーなしでリクエスト | 401 Unauthorized |
| 2 | 正しい署名でリクエスト | 200 OK |
| 3 | 不正な署名でリクエスト | 401 Unauthorized |
| 4 | 5分以上前のタイムスタンプ | 401 Unauthorized |
| 5 | `X-Signature-Version: v2` でリクエスト | 401 Unauthorized |

### ✅ 署名検証テスト

GETリクエストの署名検証用データ：

```
Method: GET
Path: /api/v1/health
Query: (なし)
Timestamp: 2026-01-23T18:30:00+09:00
Body: (なし)

Signing String:
GET
/api/v1/health

2026-01-23T18:30:00+09:00
e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
```

※ 上記のSigning Stringと御社の生成結果が一致するか確認してください。

---

## トラブルシューティング

### 「401 Unauthorized」が返される

1. **タイムスタンプの確認**
   - サーバー時刻とのズレが±5分以内か確認
   - ISO8601形式（例: `2026-01-23T18:30:00+09:00`）か確認

2. **署名の確認**
   - Signing Stringの各行が正しい順序か確認
   - 改行コード（`\n`）が正しく挿入されているか確認
   - HMAC-SHA256 → Base64 の順序で処理しているか確認

3. **ヘッダーの確認**
   - 3つのヘッダーがすべて存在するか確認
   - `X-Signature-Version` が `v1` か確認

4. **SHARED_SECRET の確認**
   - 正しいキーを使用しているか確認
   - 余計な空白や改行が含まれていないか確認

---

## お問い合わせ

認証テストで問題が発生した場合は、以下の情報とともにご連絡ください：

1. 使用したタイムスタンプ
2. 生成したSigning String（SHARED_SECRETは除く）
3. HTTPレスポンスコードとボディ
4. 使用している言語・ライブラリ

---

**ドキュメント更新日**: 2026-01-23
