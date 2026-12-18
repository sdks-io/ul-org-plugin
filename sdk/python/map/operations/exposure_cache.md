<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureCache — operations

Accessor: `client.exposure_cache` · Source: `chemical_insights_api/apis/exposure_cache.py` · 2 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_cache.get_exposure_cache_statuses

- **Route**: `GET /exposure/caches`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def get_exposure_cache_statuses(*, request_options: RequestOptionsOrDict | None = None)`
- **Returns (parsed)**: `list[CacheStatusResponse]`
- **Returns (raw)**: `ApiResult[list[CacheStatusResponse], GetExposureCacheStatusesErrorBody]`
- **Error**: `GetExposureCacheStatusesErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CacheStatusResponse` | `chemical_insights_api/models/cache_status_response.py` |
| `GetExposureCacheStatusesErrorBody` | `chemical_insights_api/errors/get_exposure_cache_statuses_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_cache.get_exposure_card_snapshot

- **Route**: `GET /exposure`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def get_exposure_card_snapshot(*, request_options: RequestOptionsOrDict | None = None)`
- **Returns (parsed)**: `list[ExposureCardResponse]`
- **Returns (raw)**: `ApiResult[list[ExposureCardResponse], GetExposureCardSnapshotErrorBody]`
- **Error**: `GetExposureCardSnapshotErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ExposureCardResponse` | `chemical_insights_api/models/exposure_card_response.py` |
| `GetExposureCardSnapshotErrorBody` | `chemical_insights_api/errors/get_exposure_card_snapshot_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

