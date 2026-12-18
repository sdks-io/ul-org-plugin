<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalProperties — operations

Accessor: `client.chemical_properties` · Source: `chemical_insights_api/apis/chemical_properties.py` · 2 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.chemical_properties.chemical_list_property

- **Route**: `GET /chemical/properties`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_list_property(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ChemicalPropertyListResponse`
- **Returns (raw)**: `ApiResult[ChemicalPropertyListResponse, ChemicalListPropertyErrorBody]`
- **Error**: `ChemicalListPropertyErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalPropertyListResponse` | `chemical_insights_api/models/chemical_property_list_response.py` |
| `ChemicalListPropertyErrorBody` | `chemical_insights_api/errors/chemical_list_property_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_properties.chemical_search_property_by_cichem_id

- **Route**: `GET /chemical/properties/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_search_property_by_cichem_id(cichem_id: str, *, projection: ChemicalPropertiesProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[ChemicalPropertyProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[ChemicalPropertyProjectionResponse], ChemicalSearchPropertyByCichemIdErrorBody]`
- **Error**: `ChemicalSearchPropertyByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalPropertiesProjectionOrStr` | `chemical_insights_api/models/enums/chemical_properties_projection.py` |
| `ChemicalPropertyProjectionResponse` | `chemical_insights_api/models/unions/chemical_property_projection_response.py` |
| `ChemicalSearchPropertyByCichemIdErrorBody` | `chemical_insights_api/errors/chemical_search_property_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

