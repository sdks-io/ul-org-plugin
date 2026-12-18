<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ChemicalImageApi — operations

Accessor: `api$chemical_image_api` · Source: `R/chemical_image_api.R` · Reference: `docs/ChemicalImageApi.md` · 1 operation

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$chemical_image_api$chemical_get_image_by_cichem_id

Render chemical structure image

- **Route**: `GET /chemical/image/by-cichem-id/{cichemId}`
- **Auth**: **none** — the API does not require a key
- **Signature**: `chemical_get_image_by_cichem_id(cichem_id, type = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `type` — query
- **Returns**: the image: a raw vector (PNG), or the SVG text with `.parse = FALSE` (the generated docs call it `data.frame`) — `chemical_get_image_by_cichem_id()` returns it; `chemical_get_image_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: binary body — a PNG comes back as a raw vector; an SVG needs `.parse = FALSE` (see r-file-handling)
- **Accept**: `image/png`, `image/svg+xml`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 404 (ProblemDetail) · 422 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`
