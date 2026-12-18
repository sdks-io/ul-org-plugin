---
name: "r-models"
description: "Load before building a request body for the Chemical Insights API R SDK, reading fields from a response, or turning results into data frames. Covers the R6 model classes and their wire-name fields, what $new() checks and what it doesn't, one-value arrays, enums passed as strings, decoding and the operations whose responses the models cannot read (.parse = FALSE), toJSONString/toSimpleType, and getting tidy data frames with jsonlite."
---

# Working with models in the Chemical Insights API R SDK

Every request body and response in the SDK is an **R6 class** generated from the API definition: one file per class under `R/` (the map's **Type sources** tables give the path), and a field table in `docs/<Class>.md`.

## Fields keep their wire names

A model's fields are named exactly as in the JSON — **camelCase** — and read with `$`:

```r
hits <- api$chemical_search_api$chemical_search_chemical_by_equal("335-67-1")
hits$total
first <- hits$data[[1]]                 # a ChemicalSearchStandardResponse
first$cichemId; first$preferredName; first$casrn
```

Operation arguments are snake_case (`cichem_id`, `next_cursor`), but **fields are not**: `first$cichem_id` is `NULL`, without an error. A `NULL` where you expected a value is most often a field name spelled the R way. Take every field name from the model file or `docs/<Class>.md`, never by converting a name in your head.

A list field holds a plain R list: `hits$data` is a list of R6 objects (index with `[[i]]`, loop with `lapply`); a list of strings is a character vector.

## Building a request body

```r
req <- AssessmentBatchByCichemIdRequest$new(cichemIds = c("CICHEM000200014", "CICHEM000201822"))
res <- api$hazard_assessments_api$hazard_batch_search_assessment_by_cichem_id(req)
```

What `$new()` does and does not check (read the class's `initialize` to be sure for a given model):

- It checks the **type** of each value you pass: a scalar string or number where one is expected, a non-empty vector for an array (`stopifnot(is.vector(x), length(x) != 0)`), R6 objects for an array of models. A wrong type stops with `stopifnot`'s message — `is.character(x) is not TRUE` — naming the check, not the field.
- It does **not** enforce required fields: a required argument you leave out leaves the field `NULL`, `toJSONString()` drops it, and the API answers `400`. Take the required fields from `docs/<Class>.md` (*required* column) or the model's roxygen `@field` lines, and pass every one.
- It does not check enum values, string patterns, lengths or ranges; the API does, with a `400`.

**One-value arrays are fine.** `AssessmentBatchByCichemIdRequest$new("CICHEM000200014")` is sent as `{"cichemIds":["CICHEM000200014"]}`: this build patches every array-of-scalars field to serialize as an array even when it holds one value (unpatched OpenAPI Generator output sends a bare string, which the API answers with `500`). Don't wrap values in `I()` — `$new()` rejects it.

A body argument also accepts a **JSON string**, sent as is — useful when the JSON already exists, or to send what a model cannot express:

```r
api$hazard_assessments_api$hazard_batch_search_assessment_by_cichem_id('{"cichemIds":["CICHEM000200014"]}')
```

The one text body — `api$chemical_search_api$chemical_batch_search_chemical_by_equal(body)` (`POST /chemical/search/equal`) — takes newline-separated search terms as one string: `paste(c("water", "50-00-0"), collapse = "\n")`.

## Enums — pass strings

Enum types (`AssessmentProjection`, `ImageType`, …) are R6 classes too, and the generated docs build them (`AssessmentProjection$new()`). **Don't.** Operations send an enum argument as is, so an R6 object goes out as garbage; pass the value as a string:

```r
api$hazard_assessments_api$hazard_search_assessment_by_cichem_id("CICHEM000200014", projection = "detail")
```

The allowed values are in the operation's roxygen `@param` line (and in the enum's file, `.parse_<Enum>()`). They are not checked before the call.

## Decoding — what comes back

`<op>()` decodes a JSON response into the return type the map names (`Returns`). Decoding:

- maps each known field and **drops unknown ones** — a field the API added since generation is not on the object;
- **does not run `$new()`'s checks** — a value of an unexpected type is stored as it came;
- fails outright for some response types, with an `ApiException` whose message is `"Failed to deserialize response"` and whose status is the **2xx** status. Each operation block's **Decode** bullet says whether its response decodes; `sdk-map.md` (*Decoding*) explains the causes.

Empty arrays decode as `list()` — a search with no match returns `total` `0` and `data`, `messages` and `suggestions` as empty lists; test with `length(x) == 0`, not `is.null(x)`.

Field **types** come from the JSON, and the generated `docs/<Model>.md` can be wrong about them: `hasStructureImage` is documented as `character` and arrives as a logical (`TRUE`/`FALSE`). Where a type matters to your code, confirm it on the smoke run's output.

### `oneOf` responses — read the wrapper's `$actual_instance`

For 42 operations the response is one of several models, chosen by the `projection` argument (the **Decode** bullet says *parses into a oneOf wrapper* and lists them). The call returns a **wrapper** — `AssessmentProjectionResponse`, `BioactivityProjectionResponse`, … — not the model:

```r
res <- api$hazard_assessments_api$hazard_search_assessment_by_cichem_id("CICHEM000318659", projection = "detail")
res$actual_type                 # "AssessmentDetailSearchResponse" — which model is inside
rows <- res$actual_instance$data  # the model; res$data is NULL
```

`res$data` is `NULL` without an error, so code written against the model's fields silently gets nothing. `res$toJSONString()` serializes the model inside, so the data-frame route below works on the wrapper unchanged. The generated `docs/<Wrapper>.md` page describes the wrapper wrongly (as if it had the model's fields): read the model the `actual_type` names, in its own file.

For an operation marked **unparseable**, pass `.parse = FALSE`: the call returns the body as one JSON string, and `jsonlite` reads it:

```r
txt <- api$chemical_properties_api$chemical_search_property_by_cichem_id("CICHEM000200014", .parse = FALSE)
props <- jsonlite::fromJSON(txt)
props$data
```

An operation that decodes today can fail on a value the model cannot hold; `r-error-handling` covers catching it.

## Data frames — the shortest path

R code usually wants a data frame, and the R6 objects are one step away from it. Two routes:

```r
# 1. Skip the models: .parse = FALSE, then jsonlite simplifies arrays of objects into data frames.
df <- jsonlite::fromJSON(
  api$hazard_assay_bioactivity_api$hazard_search_minimum_bioactivity_by_cichem_id("CICHEM000318659", .parse = FALSE)
)$data

# 2. From a decoded model: serialize it back and simplify.
res <- api$chemical_search_api$chemical_search_chemical_by_equal("335-67-1")
df <- jsonlite::fromJSON(res$toJSONString())$data
```

Route 1 works for **every** operation, decodes nothing it doesn't need, keeps fields the models drop, and needs no `oneOf` unwrapping; prefer it whenever the result goes into a data frame. Column names are the wire names (camelCase); rename with `janitor::clean_names()` or `dplyr::rename()` if the project uses snake_case. Nested objects become nested data frames or list-columns — `jsonlite::fromJSON(txt, flatten = TRUE)` flattens one level of nesting into `parent.child` columns, and `tidyr::unnest()` handles list-columns.

An empty result (`"data":[]`) simplifies to `list()`, not a zero-row data frame: check `length(df) == 0` (or `NROW(df) == 0`) before using columns, and build an empty frame of the expected columns yourself when downstream code needs one.

Missing values: an absent field is `NULL` on an R6 object and `NA` in a simplified data frame; a JSON `null` is `NA` in a data frame.

## Serializing a model

| Method | Returns |
| --- | --- |
| `$toJSONString()` | a compact JSON string (fields that are `NULL` are left out) |
| `$toSimpleType()` (alias `$toList()`) | a plain named list, nested models included |
| `$fromJSONString(json)` | fills the object from a JSON string and returns it: `ChemicalSearchStandardSearchResponse$new()$fromJSONString(txt)` |
| `$print()` | pretty-printed JSON |
| `$toString()` | the same as `$toJSONString()` |

`$toJSON()` is deprecated in favour of `$toSimpleType()`. Classes are locked (`lock_class = TRUE`) and their objects reject new fields: `res$myNote <- 1` is an error. Keep your own data beside the object, not on it.

## Handing SDK values out

Don't let R6 objects leak into the rest of the code — a Shiny output, a saved `.rds`, a function another team calls. Convert at the boundary to a data frame or a plain list (`$toSimpleType()`), so the rest of the code doesn't depend on the generated classes, which change on regeneration.

## Dates and numbers

Dates and timestamps (`exportDate`, …) arrive as **strings**; convert them yourself (`as.Date()`, `lubridate::ymd_hms()`). Numbers are doubles; integer fields are checked with `is.numeric`. Large integer IDs stay exact up to 2^53.
