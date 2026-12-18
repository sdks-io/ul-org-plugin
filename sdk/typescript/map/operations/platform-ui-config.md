<!-- Generated file — do not edit; regenerated with the SDK. -->

# PlatformUiConfig — operations

Accessor: `client.platformUiConfig` · Source: `src/resources/platform-ui-config.ts` · 5 operations · Request and error types: namespace `PlatformUiConfig`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### createColumns

- **Signature**: `createColumns(request: PlatformUiConfig.CreateColumnsRequest, options?: RequestOptions): ApiPromise<GridColumnCreatedResponse[], PlatformUiConfig.CreateColumnsError>`
- **Wire**: `POST /ui-config/grid/{gridKey}/columns`
- **Auth**: none — public; no credential is sent
- **Request body**: `application/json` — the `body` field, a bare top-level JSON array
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `GridColumnCreatedResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `PlatformUiConfig.CreateColumnsError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [404] `ProblemDetail` · `"problemDetail3"` [409] `ProblemDetail` · `"problemDetail4"` [413] `ProblemDetail` · `"problemDetail5"` [415] `ProblemDetail` · `"problemDetail6"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `PlatformUiConfig.CreateColumnsRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `gridKey` | `path` | `string` | yes |
| `body` | `body` | `GridColumnConfigRequest[]` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `GridColumnConfigRequest` | `gridColumnConfigRequestSchema` | `src/models/grid-column-config-request.ts` |
| `GridColumnCreatedResponse` | `gridColumnCreatedResponseSchema` | `src/models/grid-column-created-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### createGrid

- **Signature**: `createGrid(request: PlatformUiConfig.CreateGridRequest, options?: RequestOptions): ApiPromise<GridConfigResponse, PlatformUiConfig.CreateGridError>`
- **Wire**: `POST /ui-config/grid`
- **Auth**: none — public; no credential is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `GridConfigResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `PlatformUiConfig.CreateGridError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [409] `ProblemDetail` · `"problemDetail3"` [413] `ProblemDetail` · `"problemDetail4"` [415] `ProblemDetail` · `"problemDetail5"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `PlatformUiConfig.CreateGridRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `GridConfigRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `GridConfigRequest` | `gridConfigRequestSchema` | `src/models/grid-config-request.ts` |
| `GridConfigResponse` | `gridConfigResponseSchema` | `src/models/grid-config-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### getAllHelpContent

- **Signature**: `getAllHelpContent(options?: RequestOptions): ApiPromise<HelpContentResponse[], PlatformUiConfig.GetAllHelpContentError>`
- **Wire**: `GET /ui-config/help-content`
- **Auth**: none — public; no credential is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HelpContentResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `PlatformUiConfig.GetAllHelpContentError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

| Type | Schema value | Source |
| --- | --- | --- |
| `HelpContentResponse` | `helpContentResponseSchema` | `src/models/help-content-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### getAllLinkSpecs

- **Signature**: `getAllLinkSpecs(options?: RequestOptions): ApiPromise<LinkSpecResponse[], PlatformUiConfig.GetAllLinkSpecsError>`
- **Wire**: `GET /ui-config/link-specs`
- **Auth**: none — public; no credential is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `LinkSpecResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `PlatformUiConfig.GetAllLinkSpecsError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

| Type | Schema value | Source |
| --- | --- | --- |
| `LinkSpecResponse` | `linkSpecResponseSchema` | `src/models/link-spec-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### getByGridKey

- **Signature**: `getByGridKey(request: PlatformUiConfig.GetByGridKeyRequest, options?: RequestOptions): ApiPromise<GridConfigResponse, PlatformUiConfig.GetByGridKeyError>`
- **Wire**: `GET /ui-config/grid/search/by-grid-key/{gridKey}`
- **Auth**: none — public; no credential is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `GridConfigResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `PlatformUiConfig.GetByGridKeyError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `PlatformUiConfig.GetByGridKeyRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `gridKey` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `GridConfigResponse` | `gridConfigResponseSchema` | `src/models/grid-config-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

