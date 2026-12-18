<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# SDK map — Chemical Insights API (R)

> A generated table of contents for this SDK. Consult this map and its sub-pages to learn signatures, routes, wire names, return types and auth wiring **by lookup**. Model fields and enum values are *not* duplicated here — the map names the file declaring each class; read the shape there.

|  |  |
| --- | --- |
| Package | `chemicalinsights` |
| Version | `1.0.0` |
| API spec version | `1.0.0` |
| Depends | R (>= 3.3) — but `httr2` needs R ≥ 4.1, the real floor |
| Imports | `jsonlite` · `httr2` · `R6` · `base64enc` · `stringr` |
| Generator | OpenAPI Generator 7.27.0, `r` generator, `library=httr2`, patched for seven generator bugs (each patched line in `R/` carries a `# patched:` comment) |

All `Source` paths on this map and its sub-pages are relative to the **package root** — the directory holding this file and `DESCRIPTION`. The per-class reference pages under `docs/` (one per API class and per model) carry each operation's full description and parameter notes.

---

## Getting a client

```r
library(chemicalinsights)

client <- ApiClient$new(
  base_path = "https://api.chemicalinsights.ul.org",
  api_keys = list("x-api-key" = Sys.getenv("CHEMICAL_INSIGHTS_API_KEY"))
)
api <- chemicalinsights_api$new(client)

hits <- api$chemical_search_api$chemical_search_chemical_by_equal("335-67-1")
```

`chemicalinsights_api` (`R/chemicalinsights_api.R`) holds one instance of every API class, each built on the same `ApiClient`; `chemicalinsights_api$new()` with no argument builds a default `ApiClient`. Every API class can also be built alone: `ChemicalSearchApi$new(client)`. Nothing needs closing — httr2 opens a connection per request.

`ApiClient$new()` arguments (source: `R/api_client.R`). Every one is optional; a field can also be set after construction (`client$timeout <- 60`):

| Argument | Type | Default | What it does |
| --- | --- | --- | --- |
| `base_path` | character | `"https://api.chemicalinsights.ul.org"` | the server every call goes to |
| `api_keys` | named list | `list()` | credentials, by wire name: `"x-api-key"` (header) or `"api_key"` (query) |
| `timeout` | numeric, seconds | `NULL` — no limit of the client's own | `httr2::req_timeout()` on every request |
| `max_retry_attempts` | integer | `NULL` — no retries | retries after the first attempt (patched; see below) |
| `retry_status_codes` | integer vector | `NULL` → `c(429, 503)` | statuses that are retried once `max_retry_attempts` is set |
| `default_headers` | named character vector | `NULL` | headers added to every request |
| `user_agent` | character | `"OpenAPI-Generator/1.0.0/r"` | the `User-Agent` header |
| `username`, `password`, `access_token`, `bearer_token` | character | `NULL` | generator boilerplate: **no operation reads them** — this API authenticates with an API key only |

### Retries — off by default

With `max_retry_attempts` unset no request is repeated. Set it and each request — **of any method, a POST included** — is sent again, through `httr2::req_retry()`, when it gets a status in `retry_status_codes` (default `c(429, 503)`), with httr2's exponential backoff and its handling of `Retry-After`; httr2 prints a progress bar while it waits. **A request that gets no response — refused, DNS, TLS, timeout — is not retried** (httr2's `retry_on_failure` stays off). The generated code called an httr2 internal here and failed on every call; this build maps the two fields onto `req_retry()` (`# patched:` in `R/api_client.R`).

### Logging — none

The package logs nothing. To see the wire, wrap a call in `httr2::with_verbosity(..., verbosity = 1)` (request and response lines and headers; `2` adds bodies) — it prints the `x-api-key` header as sent.

## Error-handling model (read once — applies to every operation)

`<op>()` and `<op>_with_http_info()` signal the same conditions; neither returns a failure value.

| Outcome | What you get |
| --- | --- |
| 2xx, decoded | `<op>()` returns the decoded value (an R6 model, a list of them, or a base type); `<op>_with_http_info()` returns an `ApiResponse` (`$status_code`, `$headers`, `$response` raw bytes, `$content` the value) |
| 2xx, `.parse = FALSE` | `<op>()` returns the body as **JSON text** (one string); read it with `jsonlite::fromJSON()` |
| 2xx, body the model rejects | condition of class `ApiException` with message `"Failed to deserialize response"`; `e$ApiException$status` is the **2xx** status and `$body` holds the JSON |
| 3xx/4xx/5xx | condition of class `ApiException`; `conditionMessage(e)` and `e$ApiException$body` are the response body (JSON text — usually a `ProblemDetail`); `e$ApiException$status` the status; `e$ApiException$headers` the headers. **`$reason` is `NULL`** — the generated code reads a field `ApiResponse` does not have |
| missing required argument | condition of class `ApiException`, `$status` = `0`, `$reason` names the argument; nothing is sent |
| no response (DNS, refused, TLS, timeout) | an **httr2** condition of class `httr2_failure` — a timeout too ("Timeout was reached" in its message) — not an `ApiException` |

The conditions come from `rlang::abort(.subclass = "ApiException", ApiException = ApiException$new(...))`, so catch them with `tryCatch(..., ApiException = function(e) e$ApiException)` and read the object on the condition. `ApiException` is an R6 class (`R/api_exception.R`) with fields `status`, `reason`, `body`, `headers` and a `toString()` method.

Error statuses are **not typed**: every non-2xx arrives the same way whatever the API definition declares for it. Each operation block lists the statuses the definition declares, so you know which to expect; parse the body yourself (`jsonlite::fromJSON(e$ApiException$body)`) to reach `ProblemDetail` fields such as `title`, `detail`, `status`.

## Operations — by API class (37 pages, 194 operations)

| API class | Accessor | Operations | Page |
| --- | --- | --- | --- |
| `ChemicalCollectionsApi` | `api$chemical_collections_api` | 9 | [map/operations/chemical_collections_api.md](map/operations/chemical_collections_api.md) |
| `ChemicalDetailsApi` | `api$chemical_details_api` | 3 | [map/operations/chemical_details_api.md](map/operations/chemical_details_api.md) |
| `ChemicalIdentifiersApi` | `api$chemical_identifiers_api` | 1 | [map/operations/chemical_identifiers_api.md](map/operations/chemical_identifiers_api.md) |
| `ChemicalImageApi` | `api$chemical_image_api` | 1 | [map/operations/chemical_image_api.md](map/operations/chemical_image_api.md) |
| `ChemicalPropertiesApi` | `api$chemical_properties_api` | 2 | [map/operations/chemical_properties_api.md](map/operations/chemical_properties_api.md) |
| `ChemicalReferenceDataApi` | `api$chemical_reference_data_api` | 2 | [map/operations/chemical_reference_data_api.md](map/operations/chemical_reference_data_api.md) |
| `ChemicalSearchApi` | `api$chemical_search_api` | 4 | [map/operations/chemical_search_api.md](map/operations/chemical_search_api.md) |
| `ExposureCacheApi` | `api$exposure_cache_api` | 2 | [map/operations/exposure_cache_api.md](map/operations/exposure_cache_api.md) |
| `ExposureCDRConsumerApi` | `api$exposure_cdr_consumer_api` | 6 | [map/operations/exposure_cdr_consumer_api.md](map/operations/exposure_cdr_consumer_api.md) |
| `ExposureCDRIndustrialApi` | `api$exposure_cdr_industrial_api` | 6 | [map/operations/exposure_cdr_industrial_api.md](map/operations/exposure_cdr_industrial_api.md) |
| `ExposureEmissionApi` | `api$exposure_emission_api` | 9 | [map/operations/exposure_emission_api.md](map/operations/exposure_emission_api.md) |
| `ExposureFunctionalUseApi` | `api$exposure_functional_use_api` | 6 | [map/operations/exposure_functional_use_api.md](map/operations/exposure_functional_use_api.md) |
| `ExposureHTTKApi` | `api$exposure_httk_api` | 3 | [map/operations/exposure_httk_api.md](map/operations/exposure_httk_api.md) |
| `ExposureInVitroTKApi` | `api$exposure_in_vitro_tk_api` | 3 | [map/operations/exposure_in_vitro_tk_api.md](map/operations/exposure_in_vitro_tk_api.md) |
| `ExposureIntakeApi` | `api$exposure_intake_api` | 11 | [map/operations/exposure_intake_api.md](map/operations/exposure_intake_api.md) |
| `ExposureIVIVEApi` | `api$exposure_ivive_api` | 6 | [map/operations/exposure_ivive_api.md](map/operations/exposure_ivive_api.md) |
| `ExposureIVIVEInVivoApi` | `api$exposure_ivivein_vivo_api` | 3 | [map/operations/exposure_ivivein_vivo_api.md](map/operations/exposure_ivivein_vivo_api.md) |
| `ExposureListPresenceApi` | `api$exposure_list_presence_api` | 3 | [map/operations/exposure_list_presence_api.md](map/operations/exposure_list_presence_api.md) |
| `ExposureMediaApi` | `api$exposure_media_api` | 8 | [map/operations/exposure_media_api.md](map/operations/exposure_media_api.md) |
| `ExposureProductsApi` | `api$exposure_products_api` | 6 | [map/operations/exposure_products_api.md](map/operations/exposure_products_api.md) |
| `ExposureTKSummaryApi` | `api$exposure_tk_summary_api` | 2 | [map/operations/exposure_tk_summary_api.md](map/operations/exposure_tk_summary_api.md) |
| `ExposureUseDefinitionsApi` | `api$exposure_use_definitions_api` | 6 | [map/operations/exposure_use_definitions_api.md](map/operations/exposure_use_definitions_api.md) |
| `ExposureUseSummaryApi` | `api$exposure_use_summary_api` | 1 | [map/operations/exposure_use_summary_api.md](map/operations/exposure_use_summary_api.md) |
| `HazardAssayAnnotationApi` | `api$hazard_assay_annotation_api` | 9 | [map/operations/hazard_assay_annotation_api.md](map/operations/hazard_assay_annotation_api.md) |
| `HazardAssayBioactivityApi` | `api$hazard_assay_bioactivity_api` | 11 | [map/operations/hazard_assay_bioactivity_api.md](map/operations/hazard_assay_bioactivity_api.md) |
| `HazardAssayMCApi` | `api$hazard_assay_mc_api` | 12 | [map/operations/hazard_assay_mc_api.md](map/operations/hazard_assay_mc_api.md) |
| `HazardAssaySCApi` | `api$hazard_assay_sc_api` | 12 | [map/operations/hazard_assay_sc_api.md](map/operations/hazard_assay_sc_api.md) |
| `HazardAssessmentsApi` | `api$hazard_assessments_api` | 6 | [map/operations/hazard_assessments_api.md](map/operations/hazard_assessments_api.md) |
| `HazardHTPPApi` | `api$hazard_htpp_api` | 9 | [map/operations/hazard_htpp_api.md](map/operations/hazard_htpp_api.md) |
| `HazardHTTRApi` | `api$hazard_httr_api` | 6 | [map/operations/hazard_httr_api.md](map/operations/hazard_httr_api.md) |
| `HazardInVivoApi` | `api$hazard_in_vivo_api` | 3 | [map/operations/hazard_in_vivo_api.md](map/operations/hazard_in_vivo_api.md) |
| `HazardModelsSummaryApi` | `api$hazard_models_summary_api` | 1 | [map/operations/hazard_models_summary_api.md](map/operations/hazard_models_summary_api.md) |
| `HazardOPERAApi` | `api$hazard_opera_api` | 6 | [map/operations/hazard_opera_api.md](map/operations/hazard_opera_api.md) |
| `HazardSkinSensitizationApi` | `api$hazard_skin_sensitization_api` | 4 | [map/operations/hazard_skin_sensitization_api.md](map/operations/hazard_skin_sensitization_api.md) |
| `HazardToxCastApi` | `api$hazard_tox_cast_api` | 6 | [map/operations/hazard_tox_cast_api.md](map/operations/hazard_tox_cast_api.md) |
| `PlatformAPIKeysApi` | `api$platform_api_keys_api` | 1 | [map/operations/platform_api_keys_api.md](map/operations/platform_api_keys_api.md) |
| `PlatformUIConfigApi` | `api$platform_ui_config_api` | 5 | [map/operations/platform_ui_config_api.md](map/operations/platform_ui_config_api.md) |

### Decoding — which responses the models read

Which responses decode was settled by calling every read-only operation against production, decoding on, with the package installed. Each block's **Decode** bullet says one of:

- `parses` (137);
- `parses into a oneOf wrapper` (42): the response is one of several models, chosen by the `projection` argument. The call returns a wrapper object — `$actual_type` is the name of the model inside, `$actual_instance` the model itself. Read `res$actual_instance$data`; `res$data` is `NULL`. `res$toJSONString()` serializes the model inside, so `jsonlite::fromJSON(res$toJSONString())$data` works the same as for a plain model;
- `unparseable` (14): the model cannot hold the body (free-form objects, nested arrays, an empty body) and the call aborts with `"Failed to deserialize response"`;
- `binary body` (1): the structure image.

For an unparseable operation pass `.parse = FALSE` and read the JSON text with `jsonlite::fromJSON()` — that is also the shortest path to a data frame for any operation, and the way to keep fields the models drop. The writes (`/ui-config`, `/apikey/request`) and `POST /hazard/profiling/httr/signature/search/by-cichem-id` (a production `500`) were not decoded; their status is untested.

### Calls that need no API key

- `api$chemical_image_api$chemical_get_image_by_cichem_id` (`GET /chemical/image/by-cichem-id/{cichemId}`)
- `api$platform_api_keys_api$request_api_key` (`POST /apikey/request`)
- `api$platform_ui_config_api$create_columns` (`POST /ui-config/grid/{gridKey}/columns`)
- `api$platform_ui_config_api$create_grid` (`POST /ui-config/grid`)
- `api$platform_ui_config_api$get_all_help_content` (`GET /ui-config/help-content`)
- `api$platform_ui_config_api$get_all_link_specs` (`GET /ui-config/link-specs`)
- `api$platform_ui_config_api$get_by_grid_key` (`GET /ui-config/grid/search/by-grid-key/{gridKey}`)

### Calls that change data

Every other non-GET operation is a search that takes its input as a body. These write:

- `api$platform_api_keys_api$request_api_key` (`POST /apikey/request`)
- `api$platform_ui_config_api$create_columns` (`POST /ui-config/grid/{gridKey}/columns`)
- `api$platform_ui_config_api$create_grid` (`POST /ui-config/grid`)

## Models — where they live, how to build them

348 R6 classes, one file each under `R/` (the file is the class name in snake_case; the map's **Type sources** tables give the exact path). Fields keep the API's **wire names** — camelCase, such as `cichemId` — and are read with `$`, e.g. `hit$cichemId`. Build a request model with `<Class>$new(field = value, ...)`; every model has `toJSONString()`, `toSimpleType()` (a plain list), `fromJSONString(json)` and `print()`. Classes are locked (`lock_class = TRUE`). 29 of them are enums (`<Enum>$new("value")`), but **operations send an enum argument as is: pass the value as a string**.

## Servers & auth

| Server | `base_path` |
| --- | --- |
| prod | `https://api.chemicalinsights.ul.org` |
| localhost | `http://localhost:9300` |
| dev | `https://ulri-ci-api-dev-01.azurewebsites.net` |
| stg | `https://ulri-ci-api-stg-01.azurewebsites.net` |

`ApiClient`'s default `base_path` is the first server above. Auth is an API key, by either of two schemes the operations accept — whichever is set is sent: `api_keys[["x-api-key"]]` (header `x-api-key`) or `api_keys[["api_key"]]` (query parameter `api_key`, which puts the key in URLs and logs — prefer the header). There is no environment-variable fallback: an unset key sends nothing, and the API answers as it does to an anonymous caller.
