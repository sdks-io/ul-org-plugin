<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalReferenceData — operations

Accessor: `client.chemical_reference_data` · Source: `chemical_insights_api/apis/chemical_reference_data.py` · 2 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.chemical_reference_data.chemical_list_identifier_type

- **Route**: `GET /chemical/identifier-types`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_list_identifier_type(*, request_options: RequestOptionsOrDict | None = None)`
- **Returns (parsed)**: `list[IdentifierTypeResponse]`
- **Returns (raw)**: `ApiResult[list[IdentifierTypeResponse], ChemicalListIdentifierTypeErrorBody]`
- **Error**: `ChemicalListIdentifierTypeErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IdentifierTypeResponse` | `chemical_insights_api/models/identifier_type_response.py` |
| `ChemicalListIdentifierTypeErrorBody` | `chemical_insights_api/errors/chemical_list_identifier_type_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_reference_data.chemical_list_qc_level

- **Route**: `GET /chemical/qc-level`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_list_qc_level(*, request_options: RequestOptionsOrDict | None = None)`
- **Returns (parsed)**: `list[QcLevelResponse]`
- **Returns (raw)**: `ApiResult[list[QcLevelResponse], ChemicalListQcLevelErrorBody]`
- **Error**: `ChemicalListQcLevelErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `QcLevelResponse` | `chemical_insights_api/models/qc_level_response.py` |
| `ChemicalListQcLevelErrorBody` | `chemical_insights_api/errors/chemical_list_qc_level_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

