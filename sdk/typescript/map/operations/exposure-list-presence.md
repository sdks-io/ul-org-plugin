<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureListPresence — operations

Accessor: `client.exposureListPresence` · Source: `src/resources/exposure-list-presence.ts` · 3 operations · Request and error types: namespace `ExposureListPresence`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureBatchSearchListPresenceByCichemId

- **Signature**: `exposureBatchSearchListPresenceByCichemId(request: ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdRequest, options?: RequestOptions): ApiPromise<ListPresenceFullSearchResponse, ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdError>`
- **Wire**: `POST /exposure/use/list-presence/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `ListPresenceFullSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `ListPresenceBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ListPresenceBatchRequest` | `listPresenceBatchRequestSchema` | `src/models/list-presence-batch-request.ts` |
| `ListPresenceFullSearchResponse` | `listPresenceFullSearchResponseSchema` | `src/models/list-presence-full-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListListPresence

- **Signature**: `exposureListListPresence(request?: ExposureListPresence.ExposureListListPresenceRequest, options?: RequestOptions): ApiPromise<ListPresenceListResponse, ExposureListPresence.ExposureListListPresenceError>`
- **Wire**: `GET /exposure/use/list-presence`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ListPresenceListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureListPresence.ExposureListListPresenceError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureListPresence.ExposureListListPresenceRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `ListPresenceListResponse` | `listPresenceListResponseSchema` | `src/models/list-presence-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchListPresenceByCichemId

- **Signature**: `exposureSearchListPresenceByCichemId(request: ExposureListPresence.ExposureSearchListPresenceByCichemIdRequest, options?: RequestOptions): ApiPromise<ListPresenceResponse, ExposureListPresence.ExposureSearchListPresenceByCichemIdError>`
- **Wire**: `GET /exposure/use/list-presence/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ListPresenceResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureListPresence.ExposureSearchListPresenceByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureListPresence.ExposureSearchListPresenceByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ListPresenceResponse` | `listPresenceResponseSchema` | `src/models/list-presence-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

