<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ChemicalCollectionsApi — operations

Accessor: `api$chemical_collections_api` · Source: `R/chemical_collections_api.R` · Reference: `docs/ChemicalCollectionsApi.md` · 9 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$chemical_collections_api$chemical_batch_search_collection_by_id

Search collection by collection id using request body

- **Route**: `POST /chemical/collections/search/by-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_batch_search_collection_by_id(chemical_collection_by_id_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `chemical_collection_by_id_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `chemical_collection_by_id_request` — body, a `ChemicalCollectionByIdRequest` (`ChemicalCollectionByIdRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `ChemicalCollectionFullResponse` — `chemical_batch_search_collection_by_id()` returns it; `chemical_batch_search_collection_by_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalCollectionFullResponse` | `R/chemical_collection_full_response.R` |
| `ChemicalCollectionByIdRequest` | `R/chemical_collection_by_id_request.R` |

### api$chemical_collections_api$chemical_batch_search_collection_by_name

Search collection by name using request body

- **Route**: `POST /chemical/collections/search/by-name`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_batch_search_collection_by_name(chemical_collection_by_name_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `chemical_collection_by_name_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `chemical_collection_by_name_request` — body, a `ChemicalCollectionByNameRequest` (`ChemicalCollectionByNameRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `ChemicalCollectionFullResponse` — `chemical_batch_search_collection_by_name()` returns it; `chemical_batch_search_collection_by_name_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalCollectionFullResponse` | `R/chemical_collection_full_response.R` |
| `ChemicalCollectionByNameRequest` | `R/chemical_collection_by_name_request.R` |

### api$chemical_collections_api$chemical_batch_search_collection_chemical_by_collection_groups

Integrate chemicals across collection groups

- **Route**: `POST /chemical/collection/chemicals/integrate`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_batch_search_collection_chemical_by_collection_groups(collection_chemical_integrate_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `collection_chemical_integrate_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `collection_chemical_integrate_request` — body, a `CollectionChemicalIntegrateRequest` (`CollectionChemicalIntegrateRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: list of `CollectionChemicalIntegrateResponse` — `chemical_batch_search_collection_chemical_by_collection_groups()` returns it; `chemical_batch_search_collection_chemical_by_collection_groups_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CollectionChemicalIntegrateResponse` | `R/collection_chemical_integrate_response.R` |
| `CollectionChemicalIntegrateRequest` | `R/collection_chemical_integrate_request.R` |

### api$chemical_collections_api$chemical_get_collection_by_id

Search collection by collection id

- **Route**: `GET /chemical/collections/search/by-id/{id}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_get_collection_by_id(id, data_file = NULL, ..., .parse = TRUE)`
  - required: `id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `id` — path
- **Returns**: `ChemicalCollectionFullResponse` — `chemical_get_collection_by_id()` returns it; `chemical_get_collection_by_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalCollectionFullResponse` | `R/chemical_collection_full_response.R` |

### api$chemical_collections_api$chemical_list_collection

Get collection catalog

- **Route**: `GET /chemical/collections`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_list_collection(projection = NULL, limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `projection` — query · `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ChemicalListCollection200Response` — `chemical_list_collection()` returns it; `chemical_list_collection_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`ChemicalCollectionListResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalListCollection200Response` | `R/chemical_list_collection200_response.R` |

### api$chemical_collections_api$chemical_list_collection_chemical

List collection-chemical links

- **Route**: `GET /chemical/collection/chemicals`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_list_collection_chemical(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `CollectionChemicalListResponse` — `chemical_list_collection_chemical()` returns it; `chemical_list_collection_chemical_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CollectionChemicalListResponse` | `R/collection_chemical_list_response.R` |

### api$chemical_collections_api$chemical_search_collection_by_name

Search collection by name

- **Route**: `GET /chemical/collections/search/by-name/{name}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_search_collection_by_name(name, data_file = NULL, ..., .parse = TRUE)`
  - required: `name` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `name` — path
- **Returns**: `ChemicalCollectionFullResponse` — `chemical_search_collection_by_name()` returns it; `chemical_search_collection_by_name_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalCollectionFullResponse` | `R/chemical_collection_full_response.R` |

### api$chemical_collections_api$chemical_search_collection_chemical_by_cichem_id

Search collection chemicals by cichem id

- **Route**: `GET /chemical/collection/chemicals/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_search_collection_chemical_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `CollectionChemicalByCichemResponse` — `chemical_search_collection_chemical_by_cichem_id()` returns it; `chemical_search_collection_chemical_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`CollectionChemicalDetailsResponse`, `CollectionChemicalFullResponse`, `CollectionChemicalNavigatorChmColsHistoResponse`, `CollectionChemicalNavigatorChmColsResponse`, `CollectionChemicalNavigatorExpColsHistoResponse`, `CollectionChemicalNavigatorExpColsResponse`, `CollectionChemicalNavigatorHzdColsHistoResponse`, `CollectionChemicalNavigatorHzdColsResponse`, `CollectionChemicalNavigatorTkColsHistoResponse`, `CollectionChemicalNavigatorTkColsResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CollectionChemicalByCichemResponse` | `R/collection_chemical_by_cichem_response.R` |

### api$chemical_collections_api$chemical_search_collection_chemical_by_collection_id

Search collection chemicals by collection id

- **Route**: `GET /chemical/collection/chemicals/search/by-collection-id/{collectionId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_search_collection_chemical_by_collection_id(collection_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `collection_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `collection_id` — path `collectionId` · `projection` — query
- **Returns**: list of `CollectionChemicalByCollectionResponse` — `chemical_search_collection_chemical_by_collection_id()` returns it; `chemical_search_collection_chemical_by_collection_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`CollectionChemicalDetailsResponse`, `CollectionChemicalFullResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CollectionChemicalByCollectionResponse` | `R/collection_chemical_by_collection_response.R` |
