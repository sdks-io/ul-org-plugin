<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalImage — operations

Accessor: `client.chemical_image` · Source: `chemical_insights_api/apis/chemical_image.py` · 1 operation

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.chemical_image.chemical_get_image_by_cichem_id

- **Route**: `GET /chemical/image/by-cichem-id/{cichemId}`
- **Server**: `default`
- **Signature**: `def chemical_get_image_by_cichem_id(cichem_id: str, *, type_: ImageTypeOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `type_` — query `type`
- **Returns (parsed)**: `FileResponse`
- **Returns (raw)**: `ApiResult[FileResponse, ChemicalGetImageByCichemIdErrorBody]`
- **Error**: `ChemicalGetImageByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 404, 422, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ImageTypeOrStr` | `chemical_insights_api/models/enums/image_type.py` |
| `ChemicalGetImageByCichemIdErrorBody` | `chemical_insights_api/errors/chemical_get_image_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

