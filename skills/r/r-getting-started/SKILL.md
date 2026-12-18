---
name: "r-getting-started"
description: "Load before answering any Chemical Insights API R SDK question or writing R code against the SDK (R only). The SDK's lookup layer: install, the client and its API classes, servers and base path, auth, the SDK map (`sdk-map.md` + `map/operations/`) and how to read it, and the file that owns each fact the map leaves to the source."
---

# Getting started with the Chemical Insights API R SDK

> **Lookup layer** for Chemical Insights API R SDK code: ground every contract fact here, in the SDK map and in the source files they name — never in recall — and carry those facts onto a contract sheet before you implement. `r-integrate-chemical-insights-api` holds the workflow around it.

This page owns the SDK's *identity and surface* (install, the client, API classes, which file owns which fact). The companion skills own *usage* — `r-client-initialization`, `r-authentication`, `r-calling-endpoints`, `r-models`, `r-error-handling`, `r-configuration-resilience`, `r-file-handling` and `r-testing`; load each at its step (see **Integration workflow**) and confirm names against the installed package.

**This SDK is not an APIMatic SDK.** APIMatic does not generate R; this package comes from the open-source OpenAPI Generator (7.27.0, `r` generator, `library=httr2`), run on the same API definition as the other languages and patched for six generator bugs. Its design is different from the Python, TypeScript, C# and Java SDKs in this plugin — R6 classes, conditions instead of exceptions, no typed error bodies, no default retries — so never carry a fact over from another language's skills.

## SDK identity

| Fact | Value |
| --- | --- |
| API | Chemical Insights API |
| Package (what you install and `library()`) | `chemicalinsights` — **not on CRAN**; installed from source (see *Install*) |
| SDK source | `sdk/r/` inside this plugin — the package source tree, with `sdk-map.md` and `map/` beside `DESCRIPTION`; published at [asif-rashid/dp-ci-api-sdk-r](https://github.com/asif-rashid/dp-ci-api-sdk-r), tag `0.0.1` = package version |
| Version | `0.0.1` — re-verify this page after a version bump |
| Wrapper class | `chemicalinsights_api` — one field per API class, all sharing one `ApiClient` |
| Client class | `ApiClient` — base path, API keys, timeout, retries, default headers |
| Auth | **API key** in the `x-api-key` header — `api_keys = list("x-api-key" = ...)` · **API key** in the `api_key` query parameter — `api_keys = list("api_key" = ...)` |
| Servers | 4, chosen by `base_path`; default `https://api.chemicalinsights.ul.org` (production) |
| R floor | `DESCRIPTION` says `R (>= 3.3)`, but `httr2` needs **R ≥ 4.1** — that is the real floor |
| Imports | `httr2` · `R6` · `jsonlite` · `base64enc` · `stringr`; the code also calls `rlang` (installed with `httr2`) |
| Classes | R6 throughout: API classes, models and enums are `R6::R6Class` generators, called with `$new()` |
| Surface | 194 operations across 37 API classes · 348 model and enum classes |

## Install — from the copy in this plugin

Install the dependencies from CRAN, then the package from the copy inside this plugin, at `sdk/r/` relative to the plugin root (the directory holding `skills/`):

```r
install.packages(c("httr2", "R6", "jsonlite", "base64enc", "stringr", "rlang"))
install.packages("<plugin-root>/sdk/r", repos = NULL, type = "source")
library(chemicalinsights); packageVersion("chemicalinsights"); find.package("chemicalinsights")
```

**Run the last line too.** An install that prints no error is not proof the package loads in the R your project uses: `library()` must succeed, `packageVersion()` must print `0.0.1`, and `find.package()` shows which library it landed in. An `renv` project installs into its own library — run the install inside the project (`renv::install("<plugin-root>/sdk/r")`) and record it in `renv.lock`, or the next `renv::restore()` drops it.

Install it as a package. Do not `source()` its `R/` files into your project or `devtools::load_all()` the plugin's copy: the next regeneration of this plugin replaces that directory wholesale.

The same package is published to GitHub at [asif-rashid/dp-ci-api-sdk-r](https://github.com/asif-rashid/dp-ci-api-sdk-r), each release tagged with its package version. Install that release with `remotes::install_github("asif-rashid/dp-ci-api-sdk-r@0.0.1")` (dependencies come with it). It is also offered as `chemicalinsights_0.0.1.tar.gz` on the developer portal's R SDK page; install that the same way as the plugin copy (`install.packages("chemicalinsights_0.0.1.tar.gz", repos = NULL, type = "source")`). Whichever you use, the tag or file must match the version above.

## The surface — one wrapper, 37 API classes

```r
library(chemicalinsights)

client <- ApiClient$new(
  api_keys = list("x-api-key" = Sys.getenv("CHEMICAL_INSIGHTS_API_KEY"))
)
api <- chemicalinsights_api$new(client)

hits <- api$chemical_search_api$chemical_search_chemical_by_equal("335-67-1")
hits$data[[1]]$cichemId
```

- `api$<group>_api` is an instance of an API class (`api$chemical_search_api` is a `ChemicalSearchApi`). Each operation is a method on it, named in snake_case after the operation ID.
- The package exports every class, so an API class can be built on its own — `ChemicalSearchApi$new(client)` — when code uses one group only.
- Everything comes from `library(chemicalinsights)`; there are no submodules to import.

`sdk-map.md`'s **Operations — by API class** table lists each class, its accessor, its operation count and its page.

## Servers

The client takes a bare `base_path` string; the package has no environment enum.

| Server | `base_path` |
| --- | --- |
| Production — **the default** | `https://api.chemicalinsights.ul.org` |
| Local development | `http://localhost:9300` |
| Development | `https://ulri-ci-api-dev-01.azurewebsites.net` |
| Staging | `https://ulri-ci-api-stg-01.azurewebsites.net` |

State the `base_path` on every contract sheet that touches configuration; leaving it out is silent and means production.

## Auth pattern (two schemes, one list)

Credentials live in the client's `api_keys`, a named list keyed by **wire name**:

```r
client <- ApiClient$new(api_keys = list("x-api-key" = Sys.getenv("CHEMICAL_INSIGHTS_API_KEY")))
```

- `"x-api-key"` → sent as the `x-api-key` header. Prefer it.
- `"api_key"` → sent as the `api_key` query parameter, which writes the key into every URL and any log that records URLs.

Every operation that requires a key reads both names and sends whichever is set (both, if both are). **Nothing is checked before the call**: a missing, empty or misspelled key sends no credential, and the API answers as it does to an anonymous caller. Seven operations need no key at all; `sdk-map.md` lists them. `r-authentication` covers loading the key and rotating it.

## SDK map — look up first, open the file second

The SDK ships a generated map at its **package root** — the directory holding `DESCRIPTION`, `NAMESPACE`, `R/`, `docs/` and these two entries:

- **`sdk-map.md`** — the index: `ApiClient` arguments, retries, logging, the error model (`ApiException` conditions), which responses decode, which calls need no key or change data, models, servers and auth, and links to the operations pages.
- **`map/operations/<file>.md`** — one `###` block per operation: route, auth, signature, required arguments, each argument's role and wire name, the return type, whether it decodes, content types, the error statuses the API declares, and a **Type sources** table naming the file of every generated class it mentions.

**Installing the package does not give you the map** — it lives beside the source in this plugin, at `sdk/r/`, generated from that source in the same pass. If the plugin has been updated since you installed, reinstall from `sdk/r/` so the installed package matches the map.

Every `Source` path on the map is relative to the package root, so `R/chemical_search_api.R` opens as written from `sdk/r/`.

**The map is the locator; the source files are the shapes.** An operation's signature, route, argument roles, return type, decode status, auth and declared statuses are answered on the map — don't open a file for them. Open the one file the map names only for what it leaves out: a model's fields and their checks, an enum's values.

**Meaning is not on the map.** When what to pass depends on semantics — values a parameter accepts, what a default selects, how a search matches — read the operation's roxygen block in `R/<group>_api.R` and its section in `docs/<ApiClass>.md` before writing the sheet row, and record what you found. Parameter descriptions there carry the API's own rules (allowed `projection` values, `limit` ranges, batch sizes).

Load `sdk-map.md` before any `map/operations/` page; the pages are written to be read beside it.

## Contract facts — the map first, then the file

For everything the map leaves out, read the one file that owns the fact. Paths are relative to the package root (`sdk/r/` in this plugin):

| Question | File |
| --- | --- |
| An operation's real signature, arguments, wire names, auth lines | `R/<group>_api.R` — the `<op>_with_http_info` function |
| What an operation's parameters mean, and an example call | `docs/<ApiClass>.md` |
| The wrapper and its fields | `R/chemicalinsights_api.R` |
| `ApiClient` arguments, the request pipeline, timeout, retries, Accept/Content-Type | `R/api_client.R` (`initialize`, `Execute`) |
| What a call returns on success (`content`, `status_code`, `headers`, raw `response`) | `R/api_response.R` |
| The error object (`status`, `reason`, `body`, `headers`) | `R/api_exception.R` |
| A model's fields, their wire names and the checks `$new()` runs | `R/<model_in_snake_case>.R`, or `docs/<Model>.md` for the field table |
| An enum's allowed values | `R/<enum>.R` (`.parse_<Enum>()`) |
| Decoding a response into models | `R/api_client.R` (`deserialize`, `deserializeObj`) |
| Writing a response to a file | `R/api_client.R` (`WriteFile`, `IsBinary`) |
| What was patched after generation | `grep -rn "# patched:" R/` — each patched line says what it fixes |

**Read scoped.** The API files are long (one roxygen block and two functions per operation): `grep -n` for the operation name and read its `_with_http_info` body rather than the whole file.

Keep lookups cheap:

- Collect the contracts for **every** in-scope operation in **one** pass onto the contract sheet, then implement from it.
- Expand a model's fields only where the task reads or sets them.
- If a name here fails (`attempt to apply non-function`, `could not find function`), re-read the file the table names and report the drift; never patch around it from memory.

## Integration workflow — load the companion skill at each step

Before you write the code for each step, load the named companion skill. A typical integration reaches them in this order:

1. **Client construction** — load **r-client-initialization** before you write `ApiClient$new(...)`.
2. **Authentication** — load **r-authentication** before you set `api_keys`.
3. **Calling an endpoint** — load **r-calling-endpoints** before the first `api$<group>_api$<op>(...)` call.
4. **Models** — load **r-models** the moment a request or response value is more than a string or number: building a body, reading `$data`, turning results into a data frame.
5. **Error handling** — load **r-error-handling** before you write any `tryCatch`.
6. **Configuration & resilience** — load **r-configuration-resilience** when you set the base path, timeout, retries, headers or look at the wire.
7. **Files** — load **r-file-handling** before you call the structure-image operation or use `data_file`.
8. **Testing** — load **r-testing** before you stub the SDK.

## What a contract sheet must carry for this SDK

Beyond the usual signatures, an R sheet is incomplete without these, because each one is a decision the implementer cannot make correctly from the signature alone:

1. **The client** — where `ApiClient` and the wrapper are built, the `base_path` (default production), and where the key comes from.
2. **Required vs optional arguments** for each operation — required ones come first and are positional; optional ones default to `NULL` (not sent), except `limit`, which defaults to `1000` on every paged list operation, and is sent unless you pass another value.
3. **The decode status** of each operation, from its **Decode** bullet: `parses`; `parses into a oneOf wrapper` — then the sheet names the model the chosen `projection` produces and reads it through `$actual_instance` (`r-models`); or `unparseable` — then the sheet says `.parse = FALSE` and how the JSON text is read (`jsonlite::fromJSON()`).
4. **The return shape the code reads** — the model class and the fields used (wire names, camelCase: `$cichemId`, `$nextCursor`), or the columns of the data frame `jsonlite` gives.
5. **Paging** — for a list operation, the loop over `next_cursor` until `nextCursor` is `NULL`, and the page size.
6. **The error statuses** each operation can return (the block's **Errors** bullet), and what the code does for each — all arrive as one `ApiException` condition; the sheet names the statuses the code tells apart.
7. **That a 2xx body the model rejects aborts with `"Failed to deserialize response"`** — an `ApiException` carrying a 2xx status — and what the code does with it.
8. **Retries are off by default** — the sheet says whether this integration turns them on (`max_retry_attempts`, `retry_status_codes`), knowing they apply to every method.
9. **The timeout** — there is none by default; the sheet sets one or says why not.
10. **Enum arguments as strings** — every enum-typed argument (`projection`, `type`) is passed as a plain string from the allowed values in its roxygen `@param`.
11. **Writes** — any operation in `sdk-map.md`'s *Calls that change data* list, and what stops it running twice.
12. A **REQUIRED READING** block naming the `r-*` companions that govern the steps, with `MUST load` pointers.
