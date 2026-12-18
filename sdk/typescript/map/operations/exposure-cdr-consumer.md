<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureCdrConsumer — operations

Accessor: `client.exposureCdrConsumer` · Source: `src/resources/exposure-cdr-consumer.ts` · 6 operations · Request and error types: namespace `ExposureCdrConsumer`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureBatchSearchCdrConsumerDataByCichemId

- **Signature**: `exposureBatchSearchCdrConsumerDataByCichemId(request: ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdRequest, options?: RequestOptions): ApiPromise<CdrConsumerDataFullSearchResponse, ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdError>`
- **Wire**: `POST /exposure/use/cdr/consumer/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `CdrConsumerDataFullSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `CdrConsumerDataBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `CdrConsumerDataBatchRequest` | `cdrConsumerDataBatchRequestSchema` | `src/models/cdr-consumer-data-batch-request.ts` |
| `CdrConsumerDataFullSearchResponse` | `cdrConsumerDataFullSearchResponseSchema` | `src/models/cdr-consumer-data-full-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureBatchSearchCdrConsumerSummaryByCichemId

- **Signature**: `exposureBatchSearchCdrConsumerSummaryByCichemId(request: ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<CdrConsumerSummaryFullSearchResponse, ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdError>`
- **Wire**: `POST /exposure/use/cdr/consumer/summary/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `CdrConsumerSummaryFullSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `CdrConsumerSummaryBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `CdrConsumerSummaryBatchRequest` | `cdrConsumerSummaryBatchRequestSchema` | `src/models/cdr-consumer-summary-batch-request.ts` |
| `CdrConsumerSummaryFullSearchResponse` | `cdrConsumerSummaryFullSearchResponseSchema` | `src/models/cdr-consumer-summary-full-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListCdrConsumerData

- **Signature**: `exposureListCdrConsumerData(request?: ExposureCdrConsumer.ExposureListCdrConsumerDataRequest, options?: RequestOptions): ApiPromise<CdrConsumerDataListResponse, ExposureCdrConsumer.ExposureListCdrConsumerDataError>`
- **Wire**: `GET /exposure/use/cdr/consumer`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CdrConsumerDataListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCdrConsumer.ExposureListCdrConsumerDataError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureCdrConsumer.ExposureListCdrConsumerDataRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `CdrConsumerDataListResponse` | `cdrConsumerDataListResponseSchema` | `src/models/cdr-consumer-data-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListCdrConsumerSummary

- **Signature**: `exposureListCdrConsumerSummary(request?: ExposureCdrConsumer.ExposureListCdrConsumerSummaryRequest, options?: RequestOptions): ApiPromise<CdrConsumerSummaryListResponse, ExposureCdrConsumer.ExposureListCdrConsumerSummaryError>`
- **Wire**: `GET /exposure/use/cdr/consumer/summary`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CdrConsumerSummaryListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCdrConsumer.ExposureListCdrConsumerSummaryError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureCdrConsumer.ExposureListCdrConsumerSummaryRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `CdrConsumerSummaryListResponse` | `cdrConsumerSummaryListResponseSchema` | `src/models/cdr-consumer-summary-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchCdrConsumerDataByCichemId

- **Signature**: `exposureSearchCdrConsumerDataByCichemId(request: ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdRequest, options?: RequestOptions): ApiPromise<CdrConsumerDataResponse, ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdError>`
- **Wire**: `GET /exposure/use/cdr/consumer/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CdrConsumerDataResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `CdrConsumerDataResponse` | `cdrConsumerDataResponseSchema` | `src/models/cdr-consumer-data-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchCdrConsumerSummaryByCichemId

- **Signature**: `exposureSearchCdrConsumerSummaryByCichemId(request: ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<CdrConsumerSummaryResponse, ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdError>`
- **Wire**: `GET /exposure/use/cdr/consumer/summary/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CdrConsumerSummaryResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `CdrConsumerSummaryResponse` | `cdrConsumerSummaryResponseSchema` | `src/models/cdr-consumer-summary-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

