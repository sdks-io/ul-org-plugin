---
name: "r-authentication"
description: "Load before setting the API key on the Chemical Insights API R SDK client, or when a call is rejected with 401/403 or behaves as if no key was sent. Covers api_keys and its two wire names (x-api-key header, api_key query), what happens when the key is missing or empty, loading it from .Renviron, keyring or config, rotating it, per-user keys, the operations that need none, and requesting a key."
---

# Authenticating the Chemical Insights API R SDK client

The API authenticates with one API key. The R SDK has no auth classes, no credential functions and no environment-variable fallback: the key is a string in the client's `api_keys` list, and each operation copies it onto its request.

## `api_keys` — one named list, two wire names

```r
client <- ApiClient$new(api_keys = list("x-api-key" = Sys.getenv("CHEMICAL_INSIGHTS_API_KEY")))
```

The list is keyed by the **name the key travels under**:

| Name in `api_keys` | Sent as | Use |
| --- | --- | --- |
| `"x-api-key"` | the `x-api-key` request header | **this one** |
| `"api_key"` | the `api_key` query parameter | only where a header cannot be sent; the key then appears in every URL, proxy log and httr2 error message |

Each operation that requires a key has two lines, one per name, in its `_with_http_info` body: if the name is in `api_keys` **and its value is non-empty**, it is sent. Both names set means both are sent. Any other name — `"X-API-KEY"`, `"apiKey"`, `"apiKeyHeader"` (the scheme's name in the API definition) — is ignored without a word.

## Nothing checks the key before the call

- **Unset** (`ApiClient$new()` with no `api_keys`) → no credential is sent.
- **Empty** — `Sys.getenv("CHEMICAL_INSIGHTS_API_KEY")` returns `""` when the variable is not set → no credential is sent.
- **Misspelled name** → no credential is sent.

In each case the request goes out anonymously, and the API answers as it answers an anonymous caller: a rejection (`401`/`403`, as an `ApiException` — `r-error-handling`) or, where the server does not enforce keys, data. Code that must not run without a key checks it itself, once, before building the client:

```r
key <- Sys.getenv("CHEMICAL_INSIGHTS_API_KEY")
if (!nzchar(key)) stop("Set CHEMICAL_INSIGHTS_API_KEY (request a key on the developer portal).", call. = FALSE)
client <- ApiClient$new(api_keys = list("x-api-key" = key))
```

## Operations that need no key

Seven operations are public in the API definition and carry no auth lines: the structure image (`api$chemical_image_api$chemical_get_image_by_cichem_id`), the UI-config reads and writes, and the API-key request itself. `sdk-map.md` lists them; each block's **Auth** bullet says `none`. A key set on the client is simply not sent on them.

## Loading the key

Never write the key into code, an R Markdown document or a committed file.

- **`.Renviron`** — `CHEMICAL_INSIGHTS_API_KEY=...` in the user's `~/.Renviron` (`usethis::edit_r_environ()`), or the project's `.Renviron` listed in `.gitignore`. R reads it at startup; restart the session after editing.
- **`keyring`** — `keyring::key_get("chemical-insights")` reads it from the OS credential store; set it once with `keyring::key_set("chemical-insights")`.
- **`config`** — `config::get("chemical_insights_api_key")` where the project already keeps per-environment settings in `config.yml`; point the value at an environment variable (`!expr Sys.getenv("CHEMICAL_INSIGHTS_API_KEY")`) rather than writing the key there.
- **CI and hosted apps** — a secret exposed as an environment variable (GitHub Actions secrets, Posit Connect's *Vars*, shinyapps.io's environment variables).

## Rotating the key

`api_keys` is a live field of the shared client, so assigning it changes every later call through every API class:

```r
client$api_keys[["x-api-key"]] <- new_key
```

No rebuild is needed. Workers that built their own client (`r-client-initialization`, *Parallel workers*) keep the old key until they rebuild.

## One key per user

In a Shiny app or Plumber API where each user brings their own key, build a client per session or per request with that user's key — never assign a user's key into a client other sessions share, since every session would send it from then on.

## Getting a key

Keys are requested on the developer portal's *Get an API key* page, or with `api$platform_api_keys_api$request_api_key(ApiKeyRequest$new(email = ..., name = ..., organization = ...))` (`POST /apikey/request`). That operation **files a real request with the API's owners** — call it only when the user means to request a key, never to test something; a second request for the same email is refused (`409`).

## When a call is rejected

1. Print `nzchar(client$api_keys[["x-api-key"]])` — `FALSE` means the variable was empty when the client was built.
2. Look at the request: `httr2::with_verbosity(api$chemical_search_api$chemical_search_chemical_by_equal("335-67-1"), verbosity = 1)` shows the `x-api-key` header if it was sent (and prints the key — don't paste that output anywhere).
3. Check `base_path`: a key issued for one environment may not open another.
4. Read the body: `jsonlite::fromJSON(e$ApiException$body)$detail` (`r-error-handling`).
