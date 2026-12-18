<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalCollections — operations

Accessor: `client.chemical_collections` · Source: `chemical_insights_api/apis/chemical_collections.py` · 9 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.chemical_collections.chemical_batch_search_collection_by_id

- **Route**: `POST /chemical/collections/search/by-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_batch_search_collection_by_id(body: ChemicalCollectionByIdRequest | ChemicalCollectionByIdRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `ChemicalCollectionFullResponse`
- **Returns (raw)**: `ApiResult[ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByIdErrorBody]`
- **Error**: `ChemicalBatchSearchCollectionByIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalCollectionByIdRequest` | `chemical_insights_api/models/chemical_collection_by_id_request.py` |
| `ChemicalCollectionByIdRequestDict` | `chemical_insights_api/models/chemical_collection_by_id_request.py` |
| `ChemicalCollectionFullResponse` | `chemical_insights_api/models/chemical_collection_full_response.py` |
| `ChemicalBatchSearchCollectionByIdErrorBody` | `chemical_insights_api/errors/chemical_batch_search_collection_by_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_collections.chemical_batch_search_collection_by_name

- **Route**: `POST /chemical/collections/search/by-name`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_batch_search_collection_by_name(body: ChemicalCollectionByNameRequest | ChemicalCollectionByNameRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `ChemicalCollectionFullResponse`
- **Returns (raw)**: `ApiResult[ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByNameErrorBody]`
- **Error**: `ChemicalBatchSearchCollectionByNameErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalCollectionByNameRequest` | `chemical_insights_api/models/chemical_collection_by_name_request.py` |
| `ChemicalCollectionByNameRequestDict` | `chemical_insights_api/models/chemical_collection_by_name_request.py` |
| `ChemicalCollectionFullResponse` | `chemical_insights_api/models/chemical_collection_full_response.py` |
| `ChemicalBatchSearchCollectionByNameErrorBody` | `chemical_insights_api/errors/chemical_batch_search_collection_by_name_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_collections.chemical_batch_search_collection_chemical_by_collection_groups

- **Route**: `POST /chemical/collection/chemicals/integrate`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_batch_search_collection_chemical_by_collection_groups(body: CollectionChemicalIntegrateRequest | CollectionChemicalIntegrateRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `list[CollectionChemicalIntegrateResponse]`
- **Returns (raw)**: `ApiResult[list[CollectionChemicalIntegrateResponse], ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody]`
- **Error**: `ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CollectionChemicalIntegrateRequest` | `chemical_insights_api/models/collection_chemical_integrate_request.py` |
| `CollectionChemicalIntegrateRequestDict` | `chemical_insights_api/models/collection_chemical_integrate_request.py` |
| `CollectionChemicalIntegrateResponse` | `chemical_insights_api/models/collection_chemical_integrate_response.py` |
| `ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody` | `chemical_insights_api/errors/chemical_batch_search_collection_chemical_by_collection_groups_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_collections.chemical_get_collection_by_id

- **Route**: `GET /chemical/collections/search/by-id/{id}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_get_collection_by_id(id_: int, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `id_`
- **Params**: `id_` — path `id`
- **Returns (parsed)**: `ChemicalCollectionFullResponse`
- **Returns (raw)**: `ApiResult[ChemicalCollectionFullResponse, ChemicalGetCollectionByIdErrorBody]`
- **Error**: `ChemicalGetCollectionByIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalCollectionFullResponse` | `chemical_insights_api/models/chemical_collection_full_response.py` |
| `ChemicalGetCollectionByIdErrorBody` | `chemical_insights_api/errors/chemical_get_collection_by_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_collections.chemical_list_collection

- **Route**: `GET /chemical/collections`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_list_collection(*, projection: CollectionCatalogProjectionOrStr | None = None, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `projection` — query · `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ChemicalCollectionsResponse`
- **Returns (raw)**: `ApiResult[ChemicalCollectionsResponse, ChemicalListCollectionErrorBody]`
- **Error**: `ChemicalListCollectionErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CollectionCatalogProjectionOrStr` | `chemical_insights_api/models/enums/collection_catalog_projection.py` |
| `ChemicalCollectionsResponse` | `chemical_insights_api/models/unions/chemical_collections_response.py` |
| `ChemicalListCollectionErrorBody` | `chemical_insights_api/errors/chemical_list_collection_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_collections.chemical_list_collection_chemical

- **Route**: `GET /chemical/collection/chemicals`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_list_collection_chemical(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `CollectionChemicalListResponse`
- **Returns (raw)**: `ApiResult[CollectionChemicalListResponse, ChemicalListCollectionChemicalErrorBody]`
- **Error**: `ChemicalListCollectionChemicalErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CollectionChemicalListResponse` | `chemical_insights_api/models/collection_chemical_list_response.py` |
| `ChemicalListCollectionChemicalErrorBody` | `chemical_insights_api/errors/chemical_list_collection_chemical_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_collections.chemical_search_collection_by_name

- **Route**: `GET /chemical/collections/search/by-name/{name}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_search_collection_by_name(name: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `name`
- **Params**: `name` — path
- **Returns (parsed)**: `ChemicalCollectionFullResponse`
- **Returns (raw)**: `ApiResult[ChemicalCollectionFullResponse, ChemicalSearchCollectionByNameErrorBody]`
- **Error**: `ChemicalSearchCollectionByNameErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalCollectionFullResponse` | `chemical_insights_api/models/chemical_collection_full_response.py` |
| `ChemicalSearchCollectionByNameErrorBody` | `chemical_insights_api/errors/chemical_search_collection_by_name_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_collections.chemical_search_collection_chemical_by_cichem_id

- **Route**: `GET /chemical/collection/chemicals/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_search_collection_chemical_by_cichem_id(cichem_id: str, *, projection: CollectionChemicalByCichemProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[CollectionChemicalByCichemResponse]`
- **Returns (raw)**: `ApiResult[list[CollectionChemicalByCichemResponse], ChemicalSearchCollectionChemicalByCichemIdErrorBody]`
- **Error**: `ChemicalSearchCollectionChemicalByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CollectionChemicalByCichemProjectionOrStr` | `chemical_insights_api/models/enums/collection_chemical_by_cichem_projection.py` |
| `CollectionChemicalByCichemResponse` | `chemical_insights_api/models/unions/collection_chemical_by_cichem_response.py` |
| `ChemicalSearchCollectionChemicalByCichemIdErrorBody` | `chemical_insights_api/errors/chemical_search_collection_chemical_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_collections.chemical_search_collection_chemical_by_collection_id

- **Route**: `GET /chemical/collection/chemicals/search/by-collection-id/{collectionId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_search_collection_chemical_by_collection_id(collection_id: int, *, projection: CollectionChemicalByCollectionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `collection_id`
- **Params**: `collection_id` — path `collectionId` · `projection` — query
- **Returns (parsed)**: `list[CollectionChemicalByCollectionResponse]`
- **Returns (raw)**: `ApiResult[list[CollectionChemicalByCollectionResponse], ChemicalSearchCollectionChemicalByCollectionIdErrorBody]`
- **Error**: `ChemicalSearchCollectionChemicalByCollectionIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CollectionChemicalByCollectionProjectionOrStr` | `chemical_insights_api/models/enums/collection_chemical_by_collection_projection.py` |
| `CollectionChemicalByCollectionResponse` | `chemical_insights_api/models/unions/collection_chemical_by_collection_response.py` |
| `ChemicalSearchCollectionChemicalByCollectionIdErrorBody` | `chemical_insights_api/errors/chemical_search_collection_chemical_by_collection_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

