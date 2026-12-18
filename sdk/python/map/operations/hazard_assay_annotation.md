<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssayAnnotation — operations

Accessor: `client.hazard_assay_annotation` · Source: `chemical_insights_api/apis/hazard_assay_annotation.py` · 9 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.hazard_assay_annotation.hazard_list_assay_annotation

- **Route**: `GET /hazard/targeted-assays/assay-annotation`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_assay_annotation(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `AssayAnnotationListResponse`
- **Returns (raw)**: `ApiResult[AssayAnnotationListResponse, HazardListAssayAnnotationErrorBody]`
- **Error**: `HazardListAssayAnnotationErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `AssayAnnotationListResponse` | `chemical_insights_api/models/assay_annotation_list_response.py` |
| `HazardListAssayAnnotationErrorBody` | `chemical_insights_api/errors/hazard_list_assay_annotation_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_annotation.hazard_list_assay_list

- **Route**: `GET /hazard/targeted-assays/assay-lists`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_assay_list(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `AssayListListResponse`
- **Returns (raw)**: `ApiResult[AssayListListResponse, HazardListAssayListErrorBody]`
- **Error**: `HazardListAssayListErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `AssayListListResponse` | `chemical_insights_api/models/assay_list_list_response.py` |
| `HazardListAssayListErrorBody` | `chemical_insights_api/errors/hazard_list_assay_list_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_annotation.hazard_search_assay_annotation_by_aeid

- **Route**: `GET /hazard/targeted-assays/assay-annotation/search/by-aeid/{aeid}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_assay_annotation_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `aeid`
- **Params**: `aeid` — path
- **Returns (parsed)**: `AssayAnnotationSearchResponse`
- **Returns (raw)**: `ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAeidErrorBody]`
- **Error**: `HazardSearchAssayAnnotationByAeidErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `AssayAnnotationSearchResponse` | `chemical_insights_api/models/assay_annotation_search_response.py` |
| `HazardSearchAssayAnnotationByAeidErrorBody` | `chemical_insights_api/errors/hazard_search_assay_annotation_by_aeid_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_annotation.hazard_search_assay_annotation_by_assay_name

- **Route**: `GET /hazard/targeted-assays/assay-annotation/search/by-assay-name/{assayName}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_assay_annotation_by_assay_name(assay_name: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `assay_name`
- **Params**: `assay_name` — path `assayName`
- **Returns (parsed)**: `AssayAnnotationSearchResponse`
- **Returns (raw)**: `ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAssayNameErrorBody]`
- **Error**: `HazardSearchAssayAnnotationByAssayNameErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `AssayAnnotationSearchResponse` | `chemical_insights_api/models/assay_annotation_search_response.py` |
| `HazardSearchAssayAnnotationByAssayNameErrorBody` | `chemical_insights_api/errors/hazard_search_assay_annotation_by_assay_name_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_annotation.hazard_search_assay_annotation_by_ncbi_taxon_id

- **Route**: `GET /hazard/targeted-assays/assay-annotation/search/by-ncbi-taxon-id/{ncbiTaxonId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_assay_annotation_by_ncbi_taxon_id(ncbi_taxon_id: int, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `ncbi_taxon_id`
- **Params**: `ncbi_taxon_id` — path `ncbiTaxonId`
- **Returns (parsed)**: `AssayAnnotationSearchResponse`
- **Returns (raw)**: `ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByNcbiTaxonIdErrorBody]`
- **Error**: `HazardSearchAssayAnnotationByNcbiTaxonIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `AssayAnnotationSearchResponse` | `chemical_insights_api/models/assay_annotation_search_response.py` |
| `HazardSearchAssayAnnotationByNcbiTaxonIdErrorBody` | `chemical_insights_api/errors/hazard_search_assay_annotation_by_ncbi_taxon_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_annotation.hazard_search_assay_annotation_by_official_symbol

- **Route**: `GET /hazard/targeted-assays/assay-annotation/search/by-official-symbol/{symbol}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_assay_annotation_by_official_symbol(symbol: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `symbol`
- **Params**: `symbol` — path
- **Returns (parsed)**: `AssayAnnotationSearchResponse`
- **Returns (raw)**: `ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByOfficialSymbolErrorBody]`
- **Error**: `HazardSearchAssayAnnotationByOfficialSymbolErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `AssayAnnotationSearchResponse` | `chemical_insights_api/models/assay_annotation_search_response.py` |
| `HazardSearchAssayAnnotationByOfficialSymbolErrorBody` | `chemical_insights_api/errors/hazard_search_assay_annotation_by_official_symbol_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_annotation.hazard_search_assay_annotation_by_tissue

- **Route**: `GET /hazard/targeted-assays/assay-annotation/search/by-tissue/{tissue}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_assay_annotation_by_tissue(tissue: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `tissue`
- **Params**: `tissue` — path
- **Returns (parsed)**: `AssayAnnotationSearchResponse`
- **Returns (raw)**: `ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByTissueErrorBody]`
- **Error**: `HazardSearchAssayAnnotationByTissueErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `AssayAnnotationSearchResponse` | `chemical_insights_api/models/assay_annotation_search_response.py` |
| `HazardSearchAssayAnnotationByTissueErrorBody` | `chemical_insights_api/errors/hazard_search_assay_annotation_by_tissue_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_annotation.hazard_search_assay_list_by_aeid

- **Route**: `GET /hazard/targeted-assays/assay-lists/search/by-aeid/{aeid}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_assay_list_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `aeid`
- **Params**: `aeid` — path
- **Returns (parsed)**: `AssayListSearchResponse`
- **Returns (raw)**: `ApiResult[AssayListSearchResponse, HazardSearchAssayListByAeidErrorBody]`
- **Error**: `HazardSearchAssayListByAeidErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `AssayListSearchResponse` | `chemical_insights_api/models/assay_list_search_response.py` |
| `HazardSearchAssayListByAeidErrorBody` | `chemical_insights_api/errors/hazard_search_assay_list_by_aeid_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_annotation.hazard_search_assay_list_by_name

- **Route**: `GET /hazard/targeted-assays/assay-lists/search/by-name/{name}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_assay_list_by_name(name: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `name`
- **Params**: `name` — path
- **Returns (parsed)**: `AssayListSearchResponse`
- **Returns (raw)**: `ApiResult[AssayListSearchResponse, HazardSearchAssayListByNameErrorBody]`
- **Error**: `HazardSearchAssayListByNameErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `AssayListSearchResponse` | `chemical_insights_api/models/assay_list_search_response.py` |
| `HazardSearchAssayListByNameErrorBody` | `chemical_insights_api/errors/hazard_search_assay_list_by_name_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

