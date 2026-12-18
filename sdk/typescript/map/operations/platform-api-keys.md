<!-- Generated file — do not edit; regenerated with the SDK. -->

# PlatformApiKeys — operations

Accessor: `client.platformApiKeys` · Source: `src/resources/platform-api-keys.ts` · 1 operation · Request and error types: namespace `PlatformApiKeys`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### requestApiKey

- **Signature**: `requestApiKey(request: PlatformApiKeys.RequestApiKeyRequest, options?: RequestOptions): ApiPromise<ApiKeyRequestResponse, PlatformApiKeys.RequestApiKeyError>`
- **Wire**: `POST /apikey/request`
- **Auth**: none — public; no credential is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `ApiKeyRequestResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `PlatformApiKeys.RequestApiKeyError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [409] `ProblemDetail` · `"problemDetail3"` [413] `ProblemDetail` · `"problemDetail4"` [415] `ProblemDetail` · `"problemDetail5"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `PlatformApiKeys.RequestApiKeyRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `ApiKeyRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ApiKeyRequest` | `apiKeyRequestSchema` | `src/models/api-key-request.ts` |
| `ApiKeyRequestResponse` | `apiKeyRequestResponseSchema` | `src/models/api-key-request-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

