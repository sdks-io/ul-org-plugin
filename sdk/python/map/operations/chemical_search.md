<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalSearch — operations

Accessor: `client.chemical_search` · Source: `chemical_insights_api/apis/chemical_search.py` · 4 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.chemical_search.chemical_batch_search_chemical_by_equal

- **Route**: `POST /chemical/search/equal`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_batch_search_chemical_by_equal(body: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — text body
- **Returns (parsed)**: `list[ChemicalBatchSearchResponse]`
- **Returns (raw)**: `ApiResult[list[ChemicalBatchSearchResponse], ChemicalBatchSearchChemicalByEqualErrorBody]`
- **Error**: `ChemicalBatchSearchChemicalByEqualErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalBatchSearchResponse` | `chemical_insights_api/models/chemical_batch_search_response.py` |
| `ChemicalBatchSearchChemicalByEqualErrorBody` | `chemical_insights_api/errors/chemical_batch_search_chemical_by_equal_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_search.chemical_search_chemical_by_contain

- **Route**: `GET /chemical/search/contain/{word}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_search_chemical_by_contain(word: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `word`
- **Params**: `word` — path
- **Returns (parsed)**: `ChemicalSearchStandardSearchResponse`
- **Returns (raw)**: `ApiResult[ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByContainErrorBody]`
- **Error**: `ChemicalSearchChemicalByContainErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalSearchStandardSearchResponse` | `chemical_insights_api/models/chemical_search_standard_search_response.py` |
| `ChemicalSearchChemicalByContainErrorBody` | `chemical_insights_api/errors/chemical_search_chemical_by_contain_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_search.chemical_search_chemical_by_equal

- **Route**: `GET /chemical/search/equal/{word}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_search_chemical_by_equal(word: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `word`
- **Params**: `word` — path
- **Returns (parsed)**: `ChemicalSearchStandardSearchResponse`
- **Returns (raw)**: `ApiResult[ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByEqualErrorBody]`
- **Error**: `ChemicalSearchChemicalByEqualErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalSearchStandardSearchResponse` | `chemical_insights_api/models/chemical_search_standard_search_response.py` |
| `ChemicalSearchChemicalByEqualErrorBody` | `chemical_insights_api/errors/chemical_search_chemical_by_equal_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_search.chemical_search_chemical_by_start_with

- **Route**: `GET /chemical/search/start-with/{word}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_search_chemical_by_start_with(word: str, *, top: int | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `word`
- **Params**: `word` — path · `top` — query
- **Returns (parsed)**: `ChemicalSearchStandardSearchResponse`
- **Returns (raw)**: `ApiResult[ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByStartWithErrorBody]`
- **Error**: `ChemicalSearchChemicalByStartWithErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalSearchStandardSearchResponse` | `chemical_insights_api/models/chemical_search_standard_search_response.py` |
| `ChemicalSearchChemicalByStartWithErrorBody` | `chemical_insights_api/errors/chemical_search_chemical_by_start_with_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

