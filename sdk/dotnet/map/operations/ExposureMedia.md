<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureMedia — operations

Accessor: `client.ExposureMedia` · Source: `src/ChemicalInsightsApi/Api/ExposureMedia.cs` · 8 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureBatchSearchSampleSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchSampleSummaryByCichemId(ExposureBatchSearchSampleSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<SampleSummaryProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<SampleSummaryProjectionResponse>, ExposureBatchSearchSampleSummaryByCichemIdError>> ExposureBatchSearchSampleSummaryByCichemIdAsResult(ExposureBatchSearchSampleSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchSampleSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchSampleSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureBatchSearchSampleSummaryByCichemIdRequest.cs` |
| `SampleSummaryProjection` | `src/ChemicalInsightsApi/Models/Enums/SampleSummaryProjection.cs` |
| `SampleSummaryBatchRequest` | `src/ChemicalInsightsApi/Models/SampleSummaryBatchRequest.cs` |
| `SampleSummaryProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/SampleSummaryProjectionResponse.cs` |
| `ExposureBatchSearchSampleSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchSampleSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureBatchSearchStudyDetectionByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchStudyDetectionByCichemId(ExposureBatchSearchStudyDetectionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<StudyDetectionProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<StudyDetectionProjectionResponse>, ExposureBatchSearchStudyDetectionByCichemIdError>> ExposureBatchSearchStudyDetectionByCichemIdAsResult(ExposureBatchSearchStudyDetectionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchStudyDetectionByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchStudyDetectionByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureBatchSearchStudyDetectionByCichemIdRequest.cs` |
| `StudyDetectionProjection` | `src/ChemicalInsightsApi/Models/Enums/StudyDetectionProjection.cs` |
| `StudyDetectionBatchRequest` | `src/ChemicalInsightsApi/Models/StudyDetectionBatchRequest.cs` |
| `StudyDetectionProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/StudyDetectionProjectionResponse.cs` |
| `ExposureBatchSearchStudyDetectionByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchStudyDetectionByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureGetMediaByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureGetMediaByCichemId(ExposureGetMediaByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `IReadOnlyList<MediaResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<MediaResponse>, ExposureGetMediaByCichemIdError>> ExposureGetMediaByCichemIdAsResult(ExposureGetMediaByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureGetMediaByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureGetMediaByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureGetMediaByCichemIdRequest.cs` |
| `MediaResponse` | `src/ChemicalInsightsApi/Models/MediaResponse.cs` |
| `ExposureGetMediaByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureGetMediaByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureGetSampleSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureGetSampleSummaryByCichemId(ExposureGetSampleSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<SampleSummaryProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<SampleSummaryProjectionResponse>, ExposureGetSampleSummaryByCichemIdError>> ExposureGetSampleSummaryByCichemIdAsResult(ExposureGetSampleSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureGetSampleSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureGetSampleSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureGetSampleSummaryByCichemIdRequest.cs` |
| `SampleSummaryProjection` | `src/ChemicalInsightsApi/Models/Enums/SampleSummaryProjection.cs` |
| `SampleSummaryProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/SampleSummaryProjectionResponse.cs` |
| `ExposureGetSampleSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureGetSampleSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureGetStudyDetectionByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureGetStudyDetectionByCichemId(ExposureGetStudyDetectionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<StudyDetectionProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<StudyDetectionProjectionResponse>, ExposureGetStudyDetectionByCichemIdError>> ExposureGetStudyDetectionByCichemIdAsResult(ExposureGetStudyDetectionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureGetStudyDetectionByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureGetStudyDetectionByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureGetStudyDetectionByCichemIdRequest.cs` |
| `StudyDetectionProjection` | `src/ChemicalInsightsApi/Models/Enums/StudyDetectionProjection.cs` |
| `StudyDetectionProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/StudyDetectionProjectionResponse.cs` |
| `ExposureGetStudyDetectionByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureGetStudyDetectionByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListMedia

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListMedia(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Returns**: `IReadOnlyList<MediaResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<MediaResponse>, ExposureListMediaError>> ExposureListMediaAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListMediaError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `MediaResponse` | `src/ChemicalInsightsApi/Models/MediaResponse.cs` |
| `ExposureListMediaError` | `src/ChemicalInsightsApi/Errors/ExposureListMediaError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListSampleSummary

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListSampleSummary(ExposureListSampleSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `SampleSummaryListResponse`
- **Result**: `Task<ApiResult<SampleSummaryListResponse, ExposureListSampleSummaryError>> ExposureListSampleSummaryAsResult(ExposureListSampleSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListSampleSummaryError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListSampleSummaryRequest` | `src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureListSampleSummaryRequest.cs` |
| `SampleSummaryListResponse` | `src/ChemicalInsightsApi/Models/SampleSummaryListResponse.cs` |
| `ExposureListSampleSummaryError` | `src/ChemicalInsightsApi/Errors/ExposureListSampleSummaryError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListStudyDetection

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListStudyDetection(ExposureListStudyDetectionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `StudyDetectionListResponse`
- **Result**: `Task<ApiResult<StudyDetectionListResponse, ExposureListStudyDetectionError>> ExposureListStudyDetectionAsResult(ExposureListStudyDetectionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListStudyDetectionError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListStudyDetectionRequest` | `src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureListStudyDetectionRequest.cs` |
| `StudyDetectionListResponse` | `src/ChemicalInsightsApi/Models/StudyDetectionListResponse.cs` |
| `ExposureListStudyDetectionError` | `src/ChemicalInsightsApi/Errors/ExposureListStudyDetectionError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

