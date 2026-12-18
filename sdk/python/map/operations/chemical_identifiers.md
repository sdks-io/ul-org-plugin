<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalIdentifiers — operations

Accessor: `client.chemical_identifiers` · Source: `chemical_insights_api/apis/chemical_identifiers.py` · 1 operation

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.chemical_identifiers.chemical_search_identifier_by_cichem_id

- **Route**: `GET /chemical/identifiers/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_search_identifier_by_cichem_id(cichem_id: str, *, projection: ChemicalIdentifierProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[ChemicalIdentifierResponse]`
- **Returns (raw)**: `ApiResult[list[ChemicalIdentifierResponse], ChemicalSearchIdentifierByCichemIdErrorBody]`
- **Error**: `ChemicalSearchIdentifierByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalIdentifierProjectionOrStr` | `chemical_insights_api/models/enums/chemical_identifier_projection.py` |
| `ChemicalIdentifierResponse` | `chemical_insights_api/models/unions/chemical_identifier_response.py` |
| `ChemicalSearchIdentifierByCichemIdErrorBody` | `chemical_insights_api/errors/chemical_search_identifier_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

