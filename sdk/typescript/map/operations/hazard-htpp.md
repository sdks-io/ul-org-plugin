<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardHtpp — operations

Accessor: `client.hazardHtpp` · Source: `src/resources/hazard-htpp.ts` · 9 operations · Request and error types: namespace `HazardHtpp`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### hazardBatchSearchHtppCategoryByCichemId

- **Signature**: `hazardBatchSearchHtppCategoryByCichemId(request: HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdRequest, options?: RequestOptions): ApiPromise<HtppCategoryResponse[], HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdError>`
- **Wire**: `POST /hazard/profiling/htpp/category/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `HtppCategoryResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `HtppCategoryBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `HtppCategoryBatchRequest` | `htppCategoryBatchRequestSchema` | `src/models/htpp-category-batch-request.ts` |
| `HtppCategoryResponse` | `htppCategoryResponseSchema` | `src/models/htpp-category-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardBatchSearchHtppFeatureByCichemId

- **Signature**: `hazardBatchSearchHtppFeatureByCichemId(request: HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdRequest, options?: RequestOptions): ApiPromise<HtppFeatureProjectionResponse[], HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdError>`
- **Wire**: `POST /hazard/profiling/htpp/feature/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `HtppFeatureProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `HtppFeatureProjection` | no |
| `body` | `body` | `HtppFeatureBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `HtppFeatureProjection` | `htppFeatureProjectionSchema` | `src/models/htpp-feature-projection.ts` |
| `HtppFeatureBatchRequest` | `htppFeatureBatchRequestSchema` | `src/models/htpp-feature-batch-request.ts` |
| `HtppFeatureProjectionResponse` | `htppFeatureProjectionResponseSchema` | `src/models/unions/htpp-feature-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardBatchSearchHtppPodByCichemId

- **Signature**: `hazardBatchSearchHtppPodByCichemId(request: HazardHtpp.HazardBatchSearchHtppPodByCichemIdRequest, options?: RequestOptions): ApiPromise<HtppPodProjectionResponse[], HazardHtpp.HazardBatchSearchHtppPodByCichemIdError>`
- **Wire**: `POST /hazard/profiling/htpp/pod/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `HtppPodProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHtpp.HazardBatchSearchHtppPodByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHtpp.HazardBatchSearchHtppPodByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `HtppPodProjection` | no |
| `body` | `body` | `HtppPodBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `HtppPodProjection` | `htppPodProjectionSchema` | `src/models/htpp-pod-projection.ts` |
| `HtppPodBatchRequest` | `htppPodBatchRequestSchema` | `src/models/htpp-pod-batch-request.ts` |
| `HtppPodProjectionResponse` | `htppPodProjectionResponseSchema` | `src/models/unions/htpp-pod-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListHtppCategory

- **Signature**: `hazardListHtppCategory(request?: HazardHtpp.HazardListHtppCategoryRequest, options?: RequestOptions): ApiPromise<HtppCategoryListResponse, HazardHtpp.HazardListHtppCategoryError>`
- **Wire**: `GET /hazard/profiling/htpp/category`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HtppCategoryListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHtpp.HazardListHtppCategoryError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHtpp.HazardListHtppCategoryRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `HtppCategoryListResponse` | `htppCategoryListResponseSchema` | `src/models/htpp-category-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListHtppFeature

- **Signature**: `hazardListHtppFeature(request?: HazardHtpp.HazardListHtppFeatureRequest, options?: RequestOptions): ApiPromise<HtppFeatureListResponse, HazardHtpp.HazardListHtppFeatureError>`
- **Wire**: `GET /hazard/profiling/htpp/feature`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HtppFeatureListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHtpp.HazardListHtppFeatureError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHtpp.HazardListHtppFeatureRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `HtppFeatureListResponse` | `htppFeatureListResponseSchema` | `src/models/htpp-feature-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListHtppPod

- **Signature**: `hazardListHtppPod(request?: HazardHtpp.HazardListHtppPodRequest, options?: RequestOptions): ApiPromise<HtppPodListResponse, HazardHtpp.HazardListHtppPodError>`
- **Wire**: `GET /hazard/profiling/htpp/pod`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HtppPodListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHtpp.HazardListHtppPodError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHtpp.HazardListHtppPodRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `HtppPodListResponse` | `htppPodListResponseSchema` | `src/models/htpp-pod-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchHtppCategoryByCichemId

- **Signature**: `hazardSearchHtppCategoryByCichemId(request: HazardHtpp.HazardSearchHtppCategoryByCichemIdRequest, options?: RequestOptions): ApiPromise<HtppCategoryResponse[], HazardHtpp.HazardSearchHtppCategoryByCichemIdError>`
- **Wire**: `GET /hazard/profiling/htpp/category/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HtppCategoryResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHtpp.HazardSearchHtppCategoryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHtpp.HazardSearchHtppCategoryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `HtppCategoryResponse` | `htppCategoryResponseSchema` | `src/models/htpp-category-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchHtppFeatureByCichemId

- **Signature**: `hazardSearchHtppFeatureByCichemId(request: HazardHtpp.HazardSearchHtppFeatureByCichemIdRequest, options?: RequestOptions): ApiPromise<HtppFeatureProjectionResponse[], HazardHtpp.HazardSearchHtppFeatureByCichemIdError>`
- **Wire**: `GET /hazard/profiling/htpp/feature/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HtppFeatureProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHtpp.HazardSearchHtppFeatureByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHtpp.HazardSearchHtppFeatureByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `HtppFeatureProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `HtppFeatureProjection` | `htppFeatureProjectionSchema` | `src/models/htpp-feature-projection.ts` |
| `HtppFeatureProjectionResponse` | `htppFeatureProjectionResponseSchema` | `src/models/unions/htpp-feature-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchHtppPodByCichemId

- **Signature**: `hazardSearchHtppPodByCichemId(request: HazardHtpp.HazardSearchHtppPodByCichemIdRequest, options?: RequestOptions): ApiPromise<HtppPodProjectionResponse[], HazardHtpp.HazardSearchHtppPodByCichemIdError>`
- **Wire**: `GET /hazard/profiling/htpp/pod/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HtppPodProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHtpp.HazardSearchHtppPodByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHtpp.HazardSearchHtppPodByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `HtppPodProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `HtppPodProjection` | `htppPodProjectionSchema` | `src/models/htpp-pod-projection.ts` |
| `HtppPodProjectionResponse` | `htppPodProjectionResponseSchema` | `src/models/unions/htpp-pod-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

