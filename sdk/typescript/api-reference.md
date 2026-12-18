# Reference

> Source: [ChemicalInsightsApiClient](src/client.ts)

## ChemicalSearch

> Source: [ChemicalSearch](src/resources/chemical-search.ts)

<details>
<summary><code>chemicalBatchSearchChemicalByEqual(request: ChemicalSearch.ChemicalBatchSearchChemicalByEqualRequest, options?: RequestOptions): ApiPromise&lt;ChemicalBatchSearchResponse[], ChemicalSearch.ChemicalBatchSearchChemicalByEqualError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Accepts UTF-8 newline-separated terms (LF, CRLF or CR). Trims each line and ignores blank lines.
Uses the same normalization and equality lookup as GET equal, with no prefix/contains fallback.
The number of nonblank terms is limited to the shared batch maximum (see API limits), with 255 characters per
trimmed term (configurable) and 1,048,576 request-body bytes (configurable). Validates the whole batch before lookup.
Returns all exact matches, grouped by input order and ordered by rank, search value and id
within each term. Repeated inputs and duplicate chemicals are retained. isDuplicate is true
if a nonblank cichemId was already returned in this request, otherwise false.
Each unmatched term returns one row with null chemical fields, the submitted searchValue,
existing no-match messages in searchMsg and CASRN/InChIKey suggestions when available.
Matched rows have empty searchMsg and suggestions. No projection, sorting or result truncation.


</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalSearch.chemicalBatchSearchChemicalByEqual({
    body: "water\noxidane\n50000\nno-such-chemical",
  });
  // TODO: Handle 'response' of type ChemicalBatchSearchResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ChemicalSearch.ChemicalBatchSearchChemicalByEqualError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalSearch
  .chemicalBatchSearchChemicalByEqual({ body: "water\noxidane\n50000\nno-such-chemical" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalBatchSearchResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>string</code> | One complete search term per line; UTF-8 plain text |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalSearch.chemicalBatchSearchChemicalByEqual(request)`

- **OnSuccess**: <code>[ChemicalBatchSearchResponse](src/models/chemical-batch-search-response.ts)[]</code>
- **OnError**: throws <code>[ChemicalSearch.ChemicalBatchSearchChemicalByEqualError](src/resources/chemical-search.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalSearch.chemicalBatchSearchChemicalByEqual(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalBatchSearchResponse[], ChemicalSearch.ChemicalBatchSearchChemicalByEqualError&gt;</code>, with `result.value` of type <code>[ChemicalBatchSearchResponse](src/models/chemical-batch-search-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalSearchChemicalByContain(request: ChemicalSearch.ChemicalSearchChemicalByContainRequest, options?: RequestOptions): ApiPromise&lt;ChemicalSearchStandardSearchResponse, ChemicalSearch.ChemicalSearchChemicalByContainError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and returns rows whose modified value contains the normalized word.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalSearch.chemicalSearchChemicalByContain({ word: "chloride" });
  // TODO: Handle 'response' of type ChemicalSearchStandardSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ChemicalSearch.ChemicalSearchChemicalByContainError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalSearch
  .chemicalSearchChemicalByContain({ word: "chloride" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalSearchStandardSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>word</code> | <code>string</code> | Search word |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalSearch.chemicalSearchChemicalByContain(request)`

- **OnSuccess**: <code>[ChemicalSearchStandardSearchResponse](src/models/chemical-search-standard-search-response.ts)</code>
- **OnError**: throws <code>[ChemicalSearch.ChemicalSearchChemicalByContainError](src/resources/chemical-search.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalSearch.chemicalSearchChemicalByContain(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalSearchStandardSearchResponse, ChemicalSearch.ChemicalSearchChemicalByContainError&gt;</code>, with `result.value` of type <code>[ChemicalSearchStandardSearchResponse](src/models/chemical-search-standard-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalSearchChemicalByEqual(request: ChemicalSearch.ChemicalSearchChemicalByEqualRequest, options?: RequestOptions): ApiPromise&lt;ChemicalSearchStandardSearchResponse, ChemicalSearch.ChemicalSearchChemicalByEqualError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and returns rows whose modified value exactly matches the normalized word.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalSearch.chemicalSearchChemicalByEqual({ word: "50-00-0" });
  // TODO: Handle 'response' of type ChemicalSearchStandardSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ChemicalSearch.ChemicalSearchChemicalByEqualError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalSearch.chemicalSearchChemicalByEqual({ word: "50-00-0" }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalSearchStandardSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>word</code> | <code>string</code> | Search word |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalSearch.chemicalSearchChemicalByEqual(request)`

- **OnSuccess**: <code>[ChemicalSearchStandardSearchResponse](src/models/chemical-search-standard-search-response.ts)</code>
- **OnError**: throws <code>[ChemicalSearch.ChemicalSearchChemicalByEqualError](src/resources/chemical-search.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalSearch.chemicalSearchChemicalByEqual(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalSearchStandardSearchResponse, ChemicalSearch.ChemicalSearchChemicalByEqualError&gt;</code>, with `result.value` of type <code>[ChemicalSearchStandardSearchResponse](src/models/chemical-search-standard-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalSearchChemicalByStartWith(request: ChemicalSearch.ChemicalSearchChemicalByStartWithRequest, options?: RequestOptions): ApiPromise&lt;ChemicalSearchStandardSearchResponse, ChemicalSearch.ChemicalSearchChemicalByStartWithError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Multi-step chemical search.

1. Pre-processing: trim + uppercase; EC numbers (NNN-NNN-N), CASRN (leading zeros stripped), InChIKeys and numeric values (e.g. partial CASRN `1912-24`) keep their dashes; unicode dashes are normalized; otherwise `-` is replaced by a space.
2. Exact step: rows whose modified value equals the word (or the word without spaces) for the configured identifier/name types.
3. Prefix step (skipped for CASRN, CI chemical/compound ids, DTXSID/DTXCID, or when the first exact hit is a CASRN): rows whose modified value starts with the word, limited to `top`. InChIKey values are included only when the word is at least 14 characters long.
4. Post-processing: exact rows first, de-duplicated by chemical (first row wins), limited to `top`.

No match returns `200` with empty `data`, explanatory `messages` and optional `suggestions` (e.g. a formatted CASRN for digits-only input, or related InChIKeys).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalSearch.chemicalSearchChemicalByStartWith({ word: "water", top: 100 });
  // TODO: Handle 'response' of type ChemicalSearchStandardSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ChemicalSearch.ChemicalSearchChemicalByStartWithError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalSearch
  .chemicalSearchChemicalByStartWith({ word: "water", top: 100 })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalSearchStandardSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>word</code> | <code>string</code> | Search word: name, synonym, CASRN, EC number, InChIKey, CI chemical/compound id, DTXSID/DTXCID or a prefix of these. Max 255 characters. |
| <code>top?</code> | <code>number</code> | Maximum number of records to return. Allowed range: 1..500 (configurable). Default: 100. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalSearch.chemicalSearchChemicalByStartWith(request)`

- **OnSuccess**: <code>[ChemicalSearchStandardSearchResponse](src/models/chemical-search-standard-search-response.ts)</code>
- **OnError**: throws <code>[ChemicalSearch.ChemicalSearchChemicalByStartWithError](src/resources/chemical-search.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalSearch.chemicalSearchChemicalByStartWith(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalSearchStandardSearchResponse, ChemicalSearch.ChemicalSearchChemicalByStartWithError&gt;</code>, with `result.value` of type <code>[ChemicalSearchStandardSearchResponse](src/models/chemical-search-standard-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalDetails

> Source: [ChemicalDetails](src/resources/chemical-details.ts)

<details>
<summary><code>chemicalBatchSearchDetailByCichemId(request: ChemicalDetails.ChemicalBatchSearchDetailByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ChemicalDetailLookupResponse, ChemicalDetails.ChemicalBatchSearchDetailByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalDetails.chemicalBatchSearchDetailByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type ChemicalDetailLookupResponse
} catch (err) {
  // TODO: Handle 'err' of type ChemicalDetails.ChemicalBatchSearchDetailByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalDetails
  .chemicalBatchSearchDetailByCichemId({ body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] } })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalDetailLookupResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ChemicalDetailByCichemIdBatchRequest](src/models/chemical-detail-by-cichem-id-batch-request.ts)</code> | Batch lookup request by cichem_id |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalDetails.chemicalBatchSearchDetailByCichemId(request)`

- **OnSuccess**: <code>[ChemicalDetailLookupResponse](src/models/chemical-detail-lookup-response.ts)</code>
- **OnError**: throws <code>[ChemicalDetails.ChemicalBatchSearchDetailByCichemIdError](src/resources/chemical-details.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalDetails.chemicalBatchSearchDetailByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalDetailLookupResponse, ChemicalDetails.ChemicalBatchSearchDetailByCichemIdError&gt;</code>, with `result.value` of type <code>[ChemicalDetailLookupResponse](src/models/chemical-detail-lookup-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalListDetail(request?: ChemicalDetails.ChemicalListDetailRequest, options?: RequestOptions): ApiPromise&lt;ChemicalDetailListResponse, ChemicalDetails.ChemicalListDetailError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalDetails.chemicalListDetail();
  // TODO: Handle 'response' of type ChemicalDetailListResponse
} catch (err) {
  // TODO: Handle 'err' of type ChemicalDetails.ChemicalListDetailError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalDetails.chemicalListDetail().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalDetailListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalDetails.chemicalListDetail(request)`

- **OnSuccess**: <code>[ChemicalDetailListResponse](src/models/chemical-detail-list-response.ts)</code>
- **OnError**: throws <code>[ChemicalDetails.ChemicalListDetailError](src/resources/chemical-details.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalDetails.chemicalListDetail(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalDetailListResponse, ChemicalDetails.ChemicalListDetailError&gt;</code>, with `result.value` of type <code>[ChemicalDetailListResponse](src/models/chemical-detail-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalSearchDetailByCichemId(request: ChemicalDetails.ChemicalSearchDetailByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ChemicalDetailLookupResponse, ChemicalDetails.ChemicalSearchDetailByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalDetails.chemicalSearchDetailByCichemId({
    cichemId: "CICHEM000201822",
  });
  // TODO: Handle 'response' of type ChemicalDetailLookupResponse
} catch (err) {
  // TODO: Handle 'err' of type ChemicalDetails.ChemicalSearchDetailByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalDetails
  .chemicalSearchDetailByCichemId({ cichemId: "CICHEM000201822" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalDetailLookupResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical cichem id |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalDetails.chemicalSearchDetailByCichemId(request)`

- **OnSuccess**: <code>[ChemicalDetailLookupResponse](src/models/chemical-detail-lookup-response.ts)</code>
- **OnError**: throws <code>[ChemicalDetails.ChemicalSearchDetailByCichemIdError](src/resources/chemical-details.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalDetails.chemicalSearchDetailByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalDetailLookupResponse, ChemicalDetails.ChemicalSearchDetailByCichemIdError&gt;</code>, with `result.value` of type <code>[ChemicalDetailLookupResponse](src/models/chemical-detail-lookup-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalIdentifiers

> Source: [ChemicalIdentifiers](src/resources/chemical-identifiers.ts)

<details>
<summary><code>chemicalSearchIdentifierByCichemId(request: ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ChemicalIdentifierResponse[], ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns identifier rows for a cichem id. Projection values are case-insensitive: full (all columns), header (typeName, typeDescription, value, url; displayInHeaderLinks=true; sorted by typeSortOrder), synonyms (typeName, typeDescription, value, url; displayInSynonymsList=true; sorted by value).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalIdentifiers.chemicalSearchIdentifierByCichemId({
    cichemId: "CICHEM-001",
    projection: ChemicalIdentifierProjection.Full,
  });
  // TODO: Handle 'response' of type ChemicalIdentifierResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalIdentifiers
  .chemicalSearchIdentifierByCichemId({
    cichemId: "CICHEM-001",
    projection: ChemicalIdentifierProjection.Full,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalIdentifierResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical cichem id |
| <code>projection?</code> | <code>[ChemicalIdentifierProjection](src/models/chemical-identifier-projection.ts)</code> | Case-insensitive response projection. Allowed values: full, header, synonyms. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalIdentifiers.chemicalSearchIdentifierByCichemId(request)`

- **OnSuccess**: <code>[ChemicalIdentifierResponse](src/models/unions/chemical-identifier-response.ts)[]</code>
- **OnError**: throws <code>[ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdError](src/resources/chemical-identifiers.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalIdentifiers.chemicalSearchIdentifierByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalIdentifierResponse[], ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdError&gt;</code>, with `result.value` of type <code>[ChemicalIdentifierResponse](src/models/unions/chemical-identifier-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalReferenceData

> Source: [ChemicalReferenceData](src/resources/chemical-reference-data.ts)

<details>
<summary><code>chemicalListIdentifierType(options?: RequestOptions): ApiPromise&lt;IdentifierTypeResponse[], ChemicalReferenceData.ChemicalListIdentifierTypeError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all records from mv_identifier_types ordered by id ascending.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalReferenceData.chemicalListIdentifierType();
  // TODO: Handle 'response' of type IdentifierTypeResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ChemicalReferenceData.ChemicalListIdentifierTypeError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalReferenceData.chemicalListIdentifierType().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IdentifierTypeResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalReferenceData.chemicalListIdentifierType()`

- **OnSuccess**: <code>[IdentifierTypeResponse](src/models/identifier-type-response.ts)[]</code>
- **OnError**: throws <code>[ChemicalReferenceData.ChemicalListIdentifierTypeError](src/resources/chemical-reference-data.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalReferenceData.chemicalListIdentifierType().asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IdentifierTypeResponse[], ChemicalReferenceData.ChemicalListIdentifierTypeError&gt;</code>, with `result.value` of type <code>[IdentifierTypeResponse](src/models/identifier-type-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalListQcLevel(options?: RequestOptions): ApiPromise&lt;QcLevelResponse[], ChemicalReferenceData.ChemicalListQcLevelError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all records from mv_qc_levels ordered by weight ascending, then id ascending.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalReferenceData.chemicalListQcLevel();
  // TODO: Handle 'response' of type QcLevelResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ChemicalReferenceData.ChemicalListQcLevelError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalReferenceData.chemicalListQcLevel().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type QcLevelResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalReferenceData.chemicalListQcLevel()`

- **OnSuccess**: <code>[QcLevelResponse](src/models/qc-level-response.ts)[]</code>
- **OnError**: throws <code>[ChemicalReferenceData.ChemicalListQcLevelError](src/resources/chemical-reference-data.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalReferenceData.chemicalListQcLevel().asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;QcLevelResponse[], ChemicalReferenceData.ChemicalListQcLevelError&gt;</code>, with `result.value` of type <code>[QcLevelResponse](src/models/qc-level-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalProperties

> Source: [ChemicalProperties](src/resources/chemical-properties.ts)

<details>
<summary><code>chemicalListProperty(request?: ChemicalProperties.ChemicalListPropertyRequest, options?: RequestOptions): ApiPromise&lt;ChemicalPropertyListResponse, ChemicalProperties.ChemicalListPropertyError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns raw records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalProperties.chemicalListProperty();
  // TODO: Handle 'response' of type ChemicalPropertyListResponse
} catch (err) {
  // TODO: Handle 'err' of type ChemicalProperties.ChemicalListPropertyError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalProperties.chemicalListProperty().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalPropertyListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalProperties.chemicalListProperty(request)`

- **OnSuccess**: <code>[ChemicalPropertyListResponse](src/models/chemical-property-list-response.ts)</code>
- **OnError**: throws <code>[ChemicalProperties.ChemicalListPropertyError](src/resources/chemical-properties.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalProperties.chemicalListProperty(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalPropertyListResponse, ChemicalProperties.ChemicalListPropertyError&gt;</code>, with `result.value` of type <code>[ChemicalPropertyListResponse](src/models/chemical-property-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalSearchPropertyByCichemId(request: ChemicalProperties.ChemicalSearchPropertyByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ChemicalPropertyProjectionResponse[], ChemicalProperties.ChemicalSearchPropertyByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns the raw property records for the cichem_id when no projection is supplied. If projection=cipher-chem-props, returns grouped aggregate rows for each property name. Empty list when no records are found.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalProperties.chemicalSearchPropertyByCichemId({
    cichemId: "CICHEM000201822",
    projection: ChemicalPropertiesProjection.CipherChemProps,
  });
  // TODO: Handle 'response' of type ChemicalPropertyProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ChemicalProperties.ChemicalSearchPropertyByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalProperties
  .chemicalSearchPropertyByCichemId({
    cichemId: "CICHEM000201822",
    projection: ChemicalPropertiesProjection.CipherChemProps,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalPropertyProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical identifier (cichem_id) |
| <code>projection?</code> | <code>[ChemicalPropertiesProjection](src/models/chemical-properties-projection.ts)</code> | Case-insensitive optional projection. Allowed value: cipher-chem-props. If omitted, the raw rows are returned. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalProperties.chemicalSearchPropertyByCichemId(request)`

- **OnSuccess**: <code>[ChemicalPropertyProjectionResponse](src/models/unions/chemical-property-projection-response.ts)[]</code>
- **OnError**: throws <code>[ChemicalProperties.ChemicalSearchPropertyByCichemIdError](src/resources/chemical-properties.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalProperties.chemicalSearchPropertyByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalPropertyProjectionResponse[], ChemicalProperties.ChemicalSearchPropertyByCichemIdError&gt;</code>, with `result.value` of type <code>[ChemicalPropertyProjectionResponse](src/models/unions/chemical-property-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalImage

> Source: [ChemicalImage](src/resources/chemical-image.ts)

<details>
<summary><code>chemicalGetImageByCichemId(request: ChemicalImage.ChemicalGetImageByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;BinaryContent, ChemicalImage.ChemicalGetImageByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns a PNG or SVG image of the chemical structure rendered from the SMILES string for the given cichem_id.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalImage.chemicalGetImageByCichemId({
    cichemId: "CICHEM000201822",
    type: ImageType.Png,
  });
  // TODO: Handle 'response' of type BinaryContent
} catch (err) {
  // TODO: Handle 'err' of type ChemicalImage.ChemicalGetImageByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalImage
  .chemicalGetImageByCichemId({ cichemId: "CICHEM000201822", type: ImageType.Png })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type BinaryContent
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Chemical id |
| <code>type?</code> | <code>[ImageType](src/models/image-type.ts)</code> | Case-insensitive image type. Allowed values: png, svg. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalImage.chemicalGetImageByCichemId(request)`

- **OnSuccess**: <code>BinaryContent</code>
- **OnError**: throws <code>[ChemicalImage.ChemicalGetImageByCichemIdError](src/resources/chemical-image.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalImage.chemicalGetImageByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;BinaryContent, ChemicalImage.ChemicalGetImageByCichemIdError&gt;</code>, with `result.value` of type <code>BinaryContent</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalCollections

> Source: [ChemicalCollections](src/resources/chemical-collections.ts)

<details>
<summary><code>chemicalBatchSearchCollectionById(request: ChemicalCollections.ChemicalBatchSearchCollectionByIdRequest, options?: RequestOptions): ApiPromise&lt;ChemicalCollectionFullResponse, ChemicalCollections.ChemicalBatchSearchCollectionByIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns one collection by the public collection identifier stored in collection_id from the request body. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalCollections.chemicalBatchSearchCollectionById({ body: {} });
  // TODO: Handle 'response' of type ChemicalCollectionFullResponse
} catch (err) {
  // TODO: Handle 'err' of type ChemicalCollections.ChemicalBatchSearchCollectionByIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalCollections.chemicalBatchSearchCollectionById({ body: {} }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalCollectionFullResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ChemicalCollectionByIdRequest](src/models/chemical-collection-by-id-request.ts)</code> | By-id search request using the public collection_id value. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalCollections.chemicalBatchSearchCollectionById(request)`

- **OnSuccess**: <code>[ChemicalCollectionFullResponse](src/models/chemical-collection-full-response.ts)</code>
- **OnError**: throws <code>[ChemicalCollections.ChemicalBatchSearchCollectionByIdError](src/resources/chemical-collections.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalCollections.chemicalBatchSearchCollectionById(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalCollectionFullResponse, ChemicalCollections.ChemicalBatchSearchCollectionByIdError&gt;</code>, with `result.value` of type <code>[ChemicalCollectionFullResponse](src/models/chemical-collection-full-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalBatchSearchCollectionByName(request: ChemicalCollections.ChemicalBatchSearchCollectionByNameRequest, options?: RequestOptions): ApiPromise&lt;ChemicalCollectionFullResponse, ChemicalCollections.ChemicalBatchSearchCollectionByNameError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns one collection by name from request body. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalCollections.chemicalBatchSearchCollectionByName({ body: {} });
  // TODO: Handle 'response' of type ChemicalCollectionFullResponse
} catch (err) {
  // TODO: Handle 'err' of type ChemicalCollections.ChemicalBatchSearchCollectionByNameError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalCollections
  .chemicalBatchSearchCollectionByName({ body: {} })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalCollectionFullResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ChemicalCollectionByNameRequest](src/models/chemical-collection-by-name-request.ts)</code> | By-name search request. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalCollections.chemicalBatchSearchCollectionByName(request)`

- **OnSuccess**: <code>[ChemicalCollectionFullResponse](src/models/chemical-collection-full-response.ts)</code>
- **OnError**: throws <code>[ChemicalCollections.ChemicalBatchSearchCollectionByNameError](src/resources/chemical-collections.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalCollections.chemicalBatchSearchCollectionByName(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalCollectionFullResponse, ChemicalCollections.ChemicalBatchSearchCollectionByNameError&gt;</code>, with `result.value` of type <code>[ChemicalCollectionFullResponse](src/models/chemical-collection-full-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalBatchSearchCollectionChemicalByCollectionGroups(request: ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest, options?: RequestOptions): ApiPromise&lt;CollectionChemicalIntegrateResponse[], ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns chemicals from the union of collection ids within each group and the intersection across groups. Supports up to three groups and five collection ids per group. Empty groups are ignored; zero effective groups and no matches return an empty array.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalCollections.chemicalBatchSearchCollectionChemicalByCollectionGroups({
    body: { collections: [[1, 2, 5], [6, 7, 2], [1, 5, 9, 10]] },
  });
  // TODO: Handle 'response' of type CollectionChemicalIntegrateResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalCollections
  .chemicalBatchSearchCollectionChemicalByCollectionGroups({
    body: { collections: [[1, 2, 5], [6, 7, 2], [1, 5, 9, 10]] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CollectionChemicalIntegrateResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[CollectionChemicalIntegrateRequest](src/models/collection-chemical-integrate-request.ts)</code> | Collection groups. Collection ids are unioned within each group and the resulting groups are intersected. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalCollections.chemicalBatchSearchCollectionChemicalByCollectionGroups(request)`

- **OnSuccess**: <code>[CollectionChemicalIntegrateResponse](src/models/collection-chemical-integrate-response.ts)[]</code>
- **OnError**: throws <code>[ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsError](src/resources/chemical-collections.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalCollections.chemicalBatchSearchCollectionChemicalByCollectionGroups(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CollectionChemicalIntegrateResponse[], ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsError&gt;</code>, with `result.value` of type <code>[CollectionChemicalIntegrateResponse](src/models/collection-chemical-integrate-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalGetCollectionById(request: ChemicalCollections.ChemicalGetCollectionByIdRequest, options?: RequestOptions): ApiPromise&lt;ChemicalCollectionFullResponse, ChemicalCollections.ChemicalGetCollectionByIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns one collection by the public collection identifier stored in collection_id. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalCollections.chemicalGetCollectionById({ id: 101 });
  // TODO: Handle 'response' of type ChemicalCollectionFullResponse
} catch (err) {
  // TODO: Handle 'err' of type ChemicalCollections.ChemicalGetCollectionByIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalCollections.chemicalGetCollectionById({ id: 101 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalCollectionFullResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>id</code> | <code>number</code> | Public collection identifier backed by the collection_id column |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalCollections.chemicalGetCollectionById(request)`

- **OnSuccess**: <code>[ChemicalCollectionFullResponse](src/models/chemical-collection-full-response.ts)</code>
- **OnError**: throws <code>[ChemicalCollections.ChemicalGetCollectionByIdError](src/resources/chemical-collections.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalCollections.chemicalGetCollectionById(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalCollectionFullResponse, ChemicalCollections.ChemicalGetCollectionByIdError&gt;</code>, with `result.value` of type <code>[ChemicalCollectionFullResponse](src/models/chemical-collection-full-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalListCollection(request?: ChemicalCollections.ChemicalListCollectionRequest, options?: RequestOptions): ApiPromise&lt;ChemicalCollectionsResponse, ChemicalCollections.ChemicalListCollectionError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Individual collection responses expose the table primary key as id and collection_id as collectionId. Without projection, returns a keyset page ordered by internal id, with total equal to the page size. This replaces the former default unpaginated array; use projection=full for the previous behavior. Traversal is not a snapshot. page, size and sort are not supported on the paginated branch. With an explicit projection, returns the existing unpaginated projection array; pagination parameters are ignored. Aggregate histogram projections are summaries and do not expose collection identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalCollections.chemicalListCollection({
    projection: CollectionCatalogProjection.Full,
  });
  // TODO: Handle 'response' of type ChemicalCollectionsResponse
} catch (err) {
  // TODO: Handle 'err' of type ChemicalCollections.ChemicalListCollectionError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalCollections
  .chemicalListCollection({ projection: CollectionCatalogProjection.Full })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalCollectionsResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[CollectionCatalogProjection](src/models/collection-catalog-projection.ts)</code> | Case-insensitive response projection. Allowed values: standard, full, cipher-chm-cols-histo, cipher-chm-cols, cipher-exp-cols, cipher-exp-cols-histo, cipher-exp-thmb, cipher-hzd-cols-histo, cipher-hzd-cols, cipher-hzd-thmb, cipher-tk-cols-histo, cipher-tk-cols, cipher-tk-thmb. |
| <code>limit?</code> | <code>number</code> | List branch only: maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | List branch only: opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalCollections.chemicalListCollection(request)`

- **OnSuccess**: <code>[ChemicalCollectionsResponse](src/models/unions/chemical-collections-response.ts)</code>
- **OnError**: throws <code>[ChemicalCollections.ChemicalListCollectionError](src/resources/chemical-collections.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalCollections.chemicalListCollection(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalCollectionsResponse, ChemicalCollections.ChemicalListCollectionError&gt;</code>, with `result.value` of type <code>[ChemicalCollectionsResponse](src/models/unions/chemical-collections-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalListCollectionChemical(request?: ChemicalCollections.ChemicalListCollectionChemicalRequest, options?: RequestOptions): ApiPromise&lt;CollectionChemicalListResponse, ChemicalCollections.ChemicalListCollectionChemicalError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns link records ordered by internal id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalCollections.chemicalListCollectionChemical();
  // TODO: Handle 'response' of type CollectionChemicalListResponse
} catch (err) {
  // TODO: Handle 'err' of type ChemicalCollections.ChemicalListCollectionChemicalError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalCollections.chemicalListCollectionChemical().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CollectionChemicalListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalCollections.chemicalListCollectionChemical(request)`

- **OnSuccess**: <code>[CollectionChemicalListResponse](src/models/collection-chemical-list-response.ts)</code>
- **OnError**: throws <code>[ChemicalCollections.ChemicalListCollectionChemicalError](src/resources/chemical-collections.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalCollections.chemicalListCollectionChemical(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CollectionChemicalListResponse, ChemicalCollections.ChemicalListCollectionChemicalError&gt;</code>, with `result.value` of type <code>[CollectionChemicalListResponse](src/models/collection-chemical-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalSearchCollectionByName(request: ChemicalCollections.ChemicalSearchCollectionByNameRequest, options?: RequestOptions): ApiPromise&lt;ChemicalCollectionFullResponse, ChemicalCollections.ChemicalSearchCollectionByNameError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns one collection by name. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalCollections.chemicalSearchCollectionByName({
    name: "Priority Pollutants",
  });
  // TODO: Handle 'response' of type ChemicalCollectionFullResponse
} catch (err) {
  // TODO: Handle 'err' of type ChemicalCollections.ChemicalSearchCollectionByNameError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalCollections
  .chemicalSearchCollectionByName({ name: "Priority Pollutants" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ChemicalCollectionFullResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>name</code> | <code>string</code> | Collection name |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalCollections.chemicalSearchCollectionByName(request)`

- **OnSuccess**: <code>[ChemicalCollectionFullResponse](src/models/chemical-collection-full-response.ts)</code>
- **OnError**: throws <code>[ChemicalCollections.ChemicalSearchCollectionByNameError](src/resources/chemical-collections.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalCollections.chemicalSearchCollectionByName(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ChemicalCollectionFullResponse, ChemicalCollections.ChemicalSearchCollectionByNameError&gt;</code>, with `result.value` of type <code>[ChemicalCollectionFullResponse](src/models/chemical-collection-full-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalSearchCollectionChemicalByCichemId(request: ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;CollectionChemicalByCichemResponse[], ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all link rows for a cichem id. Projection controls response shape: full (link row columns), chemicaldetails (link row columns plus chemical details fields), cipher-chm-cols/cipher-exp-cols/cipher-hzd-cols/cipher-tk-cols (Chemistry/Exposure/Hazard/TK-cipher collections containing the chemical with domain-type tag names aggregated into collectionTypes), or cipher-chm-cols-histo/cipher-exp-cols-histo/cipher-hzd-cols-histo/cipher-tk-cols-histo (histogram of domain tag names across the corresponding cipher collections containing the chemical, plus an Unspecified bucket for collections with no domain tag).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalCollections.chemicalSearchCollectionChemicalByCichemId({
    cichemId: "DTXCID7021",
    projection: CollectionChemicalByCichemProjection.Chemicaldetails,
  });
  // TODO: Handle 'response' of type CollectionChemicalByCichemResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalCollections
  .chemicalSearchCollectionChemicalByCichemId({
    cichemId: "DTXCID7021",
    projection: CollectionChemicalByCichemProjection.Chemicaldetails,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CollectionChemicalByCichemResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical cichem id |
| <code>projection?</code> | <code>[CollectionChemicalByCichemProjection](src/models/collection-chemical-by-cichem-projection.ts)</code> | Case-insensitive response projection. Allowed values: full, chemicaldetails, cipher-chm-cols, cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols, cipher-hzd-cols-histo, cipher-tk-cols, cipher-tk-cols-histo. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalCollections.chemicalSearchCollectionChemicalByCichemId(request)`

- **OnSuccess**: <code>[CollectionChemicalByCichemResponse](src/models/unions/collection-chemical-by-cichem-response.ts)[]</code>
- **OnError**: throws <code>[ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdError](src/resources/chemical-collections.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalCollections.chemicalSearchCollectionChemicalByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CollectionChemicalByCichemResponse[], ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdError&gt;</code>, with `result.value` of type <code>[CollectionChemicalByCichemResponse](src/models/unions/collection-chemical-by-cichem-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>chemicalSearchCollectionChemicalByCollectionId(request: ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdRequest, options?: RequestOptions): ApiPromise&lt;CollectionChemicalByCollectionResponse[], ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all link rows for a collection id. Projection controls response shape: full (link row columns) or chemicaldetails (link row columns plus chemical identifier fields).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.chemicalCollections.chemicalSearchCollectionChemicalByCollectionId({
    collectionId: 1,
    projection: CollectionChemicalByCollectionProjection.Full,
  });
  // TODO: Handle 'response' of type CollectionChemicalByCollectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.chemicalCollections
  .chemicalSearchCollectionChemicalByCollectionId({
    collectionId: 1,
    projection: CollectionChemicalByCollectionProjection.Full,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CollectionChemicalByCollectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>collectionId</code> | <code>number</code> | Collection id |
| <code>projection?</code> | <code>[CollectionChemicalByCollectionProjection](src/models/collection-chemical-by-collection-projection.ts)</code> | Case-insensitive response projection. Allowed values: full, chemicaldetails. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.chemicalCollections.chemicalSearchCollectionChemicalByCollectionId(request)`

- **OnSuccess**: <code>[CollectionChemicalByCollectionResponse](src/models/unions/collection-chemical-by-collection-response.ts)[]</code>
- **OnError**: throws <code>[ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdError](src/resources/chemical-collections.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.chemicalCollections.chemicalSearchCollectionChemicalByCollectionId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CollectionChemicalByCollectionResponse[], ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdError&gt;</code>, with `result.value` of type <code>[CollectionChemicalByCollectionResponse](src/models/unions/collection-chemical-by-collection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssessments

> Source: [HazardAssessments](src/resources/hazard-assessments.ts)

<details>
<summary><code>hazardBatchSearchAssessmentByCichemId(request: HazardAssessments.HazardBatchSearchAssessmentByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;AssessmentProjectionResponse, HazardAssessments.HazardBatchSearchAssessmentByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assessments for a batch of Chemical Insights Unique Chemical IDs.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssessments.hazardBatchSearchAssessmentByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type AssessmentProjectionResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssessments.HazardBatchSearchAssessmentByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssessments
  .hazardBatchSearchAssessmentByCichemId({ body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] } })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type AssessmentProjectionResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[AssessmentProjection](src/models/assessment-projection.ts)</code> | Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, noncancer-assessments, assessments-cancer-potency. The uppercase enum names are also accepted, including surrounding whitespace. |
| <code>body</code> | <code>[AssessmentBatchByCichemIdRequest](src/models/assessment-batch-by-cichem-id-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssessments.hazardBatchSearchAssessmentByCichemId(request)`

- **OnSuccess**: <code>[AssessmentProjectionResponse](src/models/unions/assessment-projection-response.ts)</code>
- **OnError**: throws <code>[HazardAssessments.HazardBatchSearchAssessmentByCichemIdError](src/resources/hazard-assessments.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssessments.hazardBatchSearchAssessmentByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;AssessmentProjectionResponse, HazardAssessments.HazardBatchSearchAssessmentByCichemIdError&gt;</code>, with `result.value` of type <code>[AssessmentProjectionResponse](src/models/unions/assessment-projection-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardBatchSearchCarcinogenicClassificationByCichemId(request: HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;CarcinogenicClassificationSearchResponse, HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns carcinogenic classification records for a batch of Chemical Insights Unique Chemical IDs.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssessments.hazardBatchSearchCarcinogenicClassificationByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type CarcinogenicClassificationSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssessments
  .hazardBatchSearchCarcinogenicClassificationByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CarcinogenicClassificationSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[CarcinogenicClassificationBatchByCichemIdRequest](src/models/carcinogenic-classification-batch-by-cichem-id-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssessments.hazardBatchSearchCarcinogenicClassificationByCichemId(request)`

- **OnSuccess**: <code>[CarcinogenicClassificationSearchResponse](src/models/carcinogenic-classification-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdError](src/resources/hazard-assessments.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssessments.hazardBatchSearchCarcinogenicClassificationByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CarcinogenicClassificationSearchResponse, HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdError&gt;</code>, with `result.value` of type <code>[CarcinogenicClassificationSearchResponse](src/models/carcinogenic-classification-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListAssessment(request?: HazardAssessments.HazardListAssessmentRequest, options?: RequestOptions): ApiPromise&lt;AssessmentListResponse, HazardAssessments.HazardListAssessmentError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full assessment records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssessments.hazardListAssessment();
  // TODO: Handle 'response' of type AssessmentListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssessments.HazardListAssessmentError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssessments.hazardListAssessment().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type AssessmentListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssessments.hazardListAssessment(request)`

- **OnSuccess**: <code>[AssessmentListResponse](src/models/assessment-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssessments.HazardListAssessmentError](src/resources/hazard-assessments.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssessments.hazardListAssessment(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;AssessmentListResponse, HazardAssessments.HazardListAssessmentError&gt;</code>, with `result.value` of type <code>[AssessmentListResponse](src/models/assessment-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListCarcinogenicClassification(request?: HazardAssessments.HazardListCarcinogenicClassificationRequest, options?: RequestOptions): ApiPromise&lt;CarcinogenicClassificationListResponse, HazardAssessments.HazardListCarcinogenicClassificationError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns carcinogenic classification records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssessments.hazardListCarcinogenicClassification();
  // TODO: Handle 'response' of type CarcinogenicClassificationListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssessments.HazardListCarcinogenicClassificationError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssessments.hazardListCarcinogenicClassification().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CarcinogenicClassificationListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssessments.hazardListCarcinogenicClassification(request)`

- **OnSuccess**: <code>[CarcinogenicClassificationListResponse](src/models/carcinogenic-classification-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssessments.HazardListCarcinogenicClassificationError](src/resources/hazard-assessments.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssessments.hazardListCarcinogenicClassification(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CarcinogenicClassificationListResponse, HazardAssessments.HazardListCarcinogenicClassificationError&gt;</code>, with `result.value` of type <code>[CarcinogenicClassificationListResponse](src/models/carcinogenic-classification-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchAssessmentByCichemId(request: HazardAssessments.HazardSearchAssessmentByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;AssessmentProjectionResponse, HazardAssessments.HazardSearchAssessmentByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns hazard assessment records for a single Chemical Insights Unique Chemical ID. Empty matches return data=[].

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssessments.hazardSearchAssessmentByCichemId({
    cichemId: "CICHEM000242008",
  });
  // TODO: Handle 'response' of type AssessmentProjectionResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssessments.HazardSearchAssessmentByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssessments
  .hazardSearchAssessmentByCichemId({ cichemId: "CICHEM000242008" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type AssessmentProjectionResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Unique Chemical ID |
| <code>projection?</code> | <code>[AssessmentProjection](src/models/assessment-projection.ts)</code> | Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, noncancer-assessments, assessments-cancer-potency. The uppercase enum names CIPHER_EXEC_SUMMARY, NONCANCER_ASSESSMENTS, and ASSESSMENTS_CANCER_POTENCY are also accepted for this query parameter, including surrounding whitespace. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssessments.hazardSearchAssessmentByCichemId(request)`

- **OnSuccess**: <code>[AssessmentProjectionResponse](src/models/unions/assessment-projection-response.ts)</code>
- **OnError**: throws <code>[HazardAssessments.HazardSearchAssessmentByCichemIdError](src/resources/hazard-assessments.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssessments.hazardSearchAssessmentByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;AssessmentProjectionResponse, HazardAssessments.HazardSearchAssessmentByCichemIdError&gt;</code>, with `result.value` of type <code>[AssessmentProjectionResponse](src/models/unions/assessment-projection-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchCarcinogenicClassificationByCichemId(request: HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;CarcinogenicClassificationSearchResponse, HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns carcinogenic classification records for one Chemical Insights Unique Chemical ID. Empty matches return data=[].

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssessments.hazardSearchCarcinogenicClassificationByCichemId({
    cichemId: "CICHEM000215970",
  });
  // TODO: Handle 'response' of type CarcinogenicClassificationSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssessments
  .hazardSearchCarcinogenicClassificationByCichemId({ cichemId: "CICHEM000215970" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CarcinogenicClassificationSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Unique Chemical ID |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssessments.hazardSearchCarcinogenicClassificationByCichemId(request)`

- **OnSuccess**: <code>[CarcinogenicClassificationSearchResponse](src/models/carcinogenic-classification-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdError](src/resources/hazard-assessments.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssessments.hazardSearchCarcinogenicClassificationByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CarcinogenicClassificationSearchResponse, HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdError&gt;</code>, with `result.value` of type <code>[CarcinogenicClassificationSearchResponse](src/models/carcinogenic-classification-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## HazardInVivo

> Source: [HazardInVivo](src/resources/hazard-in-vivo.ts)

<details>
<summary><code>hazardBatchSearchInVivoSummaryByCichemId(request: HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;InVivoSummaryLookupProjectionResponse, HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all matching in vivo records for a batch of Chemical Insights Unique Chemical IDs using the selected projection, without pagination or sorting.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardInVivo.hazardBatchSearchInVivoSummaryByCichemId({
    projection: InVivoSummaryProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type InVivoSummaryLookupProjectionResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardInVivo
  .hazardBatchSearchInVivoSummaryByCichemId({
    projection: InVivoSummaryProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type InVivoSummaryLookupProjectionResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[InVivoSummaryProjection](src/models/in-vivo-summary-projection.ts)</code> | Response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter, including surrounding whitespace. |
| <code>body</code> | <code>[InVivoSummaryBatchByCichemIdRequest](src/models/in-vivo-summary-batch-by-cichem-id-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardInVivo.hazardBatchSearchInVivoSummaryByCichemId(request)`

- **OnSuccess**: <code>[InVivoSummaryLookupProjectionResponse](src/models/unions/in-vivo-summary-lookup-projection-response.ts)</code>
- **OnError**: throws <code>[HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdError](src/resources/hazard-in-vivo.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardInVivo.hazardBatchSearchInVivoSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;InVivoSummaryLookupProjectionResponse, HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[InVivoSummaryLookupProjectionResponse](src/models/unions/in-vivo-summary-lookup-projection-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListInVivoSummary(request?: HazardInVivo.HazardListInVivoSummaryRequest, options?: RequestOptions): ApiPromise&lt;InVivoSummaryListResponse, HazardInVivo.HazardListInVivoSummaryError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full in vivo summary records ordered by cichem_id and id using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardInVivo.hazardListInVivoSummary();
  // TODO: Handle 'response' of type InVivoSummaryListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardInVivo.HazardListInVivoSummaryError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardInVivo.hazardListInVivoSummary().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type InVivoSummaryListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1-10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardInVivo.hazardListInVivoSummary(request)`

- **OnSuccess**: <code>[InVivoSummaryListResponse](src/models/in-vivo-summary-list-response.ts)</code>
- **OnError**: throws <code>[HazardInVivo.HazardListInVivoSummaryError](src/resources/hazard-in-vivo.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardInVivo.hazardListInVivoSummary(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;InVivoSummaryListResponse, HazardInVivo.HazardListInVivoSummaryError&gt;</code>, with `result.value` of type <code>[InVivoSummaryListResponse](src/models/in-vivo-summary-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchInVivoSummaryByCichemId(request: HazardInVivo.HazardSearchInVivoSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;InVivoSummaryLookupProjectionResponse, HazardInVivo.HazardSearchInVivoSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all matching records for one Chemical Insights Unique Chemical ID using the selected projection, without pagination or sorting. The cipher-exec-summary projection returns its existing aggregated hierarchy.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardInVivo.hazardSearchInVivoSummaryByCichemId({
    cichemId: "CICHEM000238485",
  });
  // TODO: Handle 'response' of type InVivoSummaryLookupProjectionResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardInVivo.HazardSearchInVivoSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardInVivo
  .hazardSearchInVivoSummaryByCichemId({ cichemId: "CICHEM000238485" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type InVivoSummaryLookupProjectionResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Unique Chemical ID |
| <code>projection?</code> | <code>[InVivoSummaryProjection](src/models/in-vivo-summary-projection.ts)</code> | Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter, including surrounding whitespace. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardInVivo.hazardSearchInVivoSummaryByCichemId(request)`

- **OnSuccess**: <code>[InVivoSummaryLookupProjectionResponse](src/models/unions/in-vivo-summary-lookup-projection-response.ts)</code>
- **OnError**: throws <code>[HazardInVivo.HazardSearchInVivoSummaryByCichemIdError](src/resources/hazard-in-vivo.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardInVivo.hazardSearchInVivoSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;InVivoSummaryLookupProjectionResponse, HazardInVivo.HazardSearchInVivoSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[InVivoSummaryLookupProjectionResponse](src/models/unions/in-vivo-summary-lookup-projection-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## HazardOpera

> Source: [HazardOpera](src/resources/hazard-opera.ts)

<details>
<summary><code>hazardBatchSearchOperaCatmosEndpointByCichemId(request: HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;OperaCatmosEndpointProjectionResponse[], HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all OPERA CatMOS endpoint prediction records for the provided list of cichem_id values.
Supports optional 'projection' query parameter.
Allowed projection values: detail (default), cipher-catmos.
Returns an empty list when no records match (not an error).


</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardOpera.hazardBatchSearchOperaCatmosEndpointByCichemId({
    projection: OperaCatmosEndpointProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type OperaCatmosEndpointProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardOpera
  .hazardBatchSearchOperaCatmosEndpointByCichemId({
    projection: OperaCatmosEndpointProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type OperaCatmosEndpointProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[OperaCatmosEndpointProjection](src/models/opera-catmos-endpoint-projection.ts)</code> | Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |
| <code>body</code> | <code>[OperaCatmosEndpointBatchRequest](src/models/opera-catmos-endpoint-batch-request.ts)</code> | Batch lookup request by cichem_id |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardOpera.hazardBatchSearchOperaCatmosEndpointByCichemId(request)`

- **OnSuccess**: <code>[OperaCatmosEndpointProjectionResponse](src/models/unions/opera-catmos-endpoint-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdError](src/resources/hazard-opera.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardOpera.hazardBatchSearchOperaCatmosEndpointByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;OperaCatmosEndpointProjectionResponse[], HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdError&gt;</code>, with `result.value` of type <code>[OperaCatmosEndpointProjectionResponse](src/models/unions/opera-catmos-endpoint-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardBatchSearchOperaCerappComparaEndpointByCichemId(request: HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;OperaCerappComparaEndpointProjectionResponse[], HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the provided list of cichem_id values.
Supports optional 'projection' query parameter.
Allowed projection values: detail (default), cipher-compara.
Returns an empty list when no records match (not an error).


</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardOpera.hazardBatchSearchOperaCerappComparaEndpointByCichemId({
    projection: OperaCerappComparaEndpointProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type OperaCerappComparaEndpointProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardOpera
  .hazardBatchSearchOperaCerappComparaEndpointByCichemId({
    projection: OperaCerappComparaEndpointProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type OperaCerappComparaEndpointProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[OperaCerappComparaEndpointProjection](src/models/opera-cerapp-compara-endpoint-projection.ts)</code> | Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |
| <code>body</code> | <code>[OperaCerappComparaEndpointBatchRequest](src/models/opera-cerapp-compara-endpoint-batch-request.ts)</code> | Batch lookup request by cichem_id |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardOpera.hazardBatchSearchOperaCerappComparaEndpointByCichemId(request)`

- **OnSuccess**: <code>[OperaCerappComparaEndpointProjectionResponse](src/models/unions/opera-cerapp-compara-endpoint-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdError](src/resources/hazard-opera.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardOpera.hazardBatchSearchOperaCerappComparaEndpointByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;OperaCerappComparaEndpointProjectionResponse[], HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdError&gt;</code>, with `result.value` of type <code>[OperaCerappComparaEndpointProjectionResponse](src/models/unions/opera-cerapp-compara-endpoint-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListOperaCatmosEndpoint(request?: HazardOpera.HazardListOperaCatmosEndpointRequest, options?: RequestOptions): ApiPromise&lt;OperaCatmosEndpointListResponse, HazardOpera.HazardListOperaCatmosEndpointError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardOpera.hazardListOperaCatmosEndpoint();
  // TODO: Handle 'response' of type OperaCatmosEndpointListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardOpera.HazardListOperaCatmosEndpointError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardOpera.hazardListOperaCatmosEndpoint().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type OperaCatmosEndpointListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardOpera.hazardListOperaCatmosEndpoint(request)`

- **OnSuccess**: <code>[OperaCatmosEndpointListResponse](src/models/opera-catmos-endpoint-list-response.ts)</code>
- **OnError**: throws <code>[HazardOpera.HazardListOperaCatmosEndpointError](src/resources/hazard-opera.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardOpera.hazardListOperaCatmosEndpoint(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;OperaCatmosEndpointListResponse, HazardOpera.HazardListOperaCatmosEndpointError&gt;</code>, with `result.value` of type <code>[OperaCatmosEndpointListResponse](src/models/opera-catmos-endpoint-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListOperaCerappComparaEndpoint(request?: HazardOpera.HazardListOperaCerappComparaEndpointRequest, options?: RequestOptions): ApiPromise&lt;OperaCerappComparaEndpointListResponse, HazardOpera.HazardListOperaCerappComparaEndpointError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardOpera.hazardListOperaCerappComparaEndpoint();
  // TODO: Handle 'response' of type OperaCerappComparaEndpointListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardOpera.HazardListOperaCerappComparaEndpointError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardOpera.hazardListOperaCerappComparaEndpoint().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type OperaCerappComparaEndpointListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardOpera.hazardListOperaCerappComparaEndpoint(request)`

- **OnSuccess**: <code>[OperaCerappComparaEndpointListResponse](src/models/opera-cerapp-compara-endpoint-list-response.ts)</code>
- **OnError**: throws <code>[HazardOpera.HazardListOperaCerappComparaEndpointError](src/resources/hazard-opera.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardOpera.hazardListOperaCerappComparaEndpoint(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;OperaCerappComparaEndpointListResponse, HazardOpera.HazardListOperaCerappComparaEndpointError&gt;</code>, with `result.value` of type <code>[OperaCerappComparaEndpointListResponse](src/models/opera-cerapp-compara-endpoint-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchOperaCatmosEndpointByCichemId(request: HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;OperaCatmosEndpointProjectionResponse[], HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all OPERA CatMOS endpoint prediction records for the given cichem_id.
Supports optional 'projection' query parameter to control response shape:
- detail (default): all fields including neighbor arrays
- cipher-catmos: optimized fields for Navigator UI (includes neighbor arrays)
Returns an empty list when no records are found (not an error).


</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardOpera.hazardSearchOperaCatmosEndpointByCichemId({
    cichemId: "CICHEM-001",
    projection: OperaCatmosEndpointProjection.Detail,
  });
  // TODO: Handle 'response' of type OperaCatmosEndpointProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardOpera
  .hazardSearchOperaCatmosEndpointByCichemId({
    cichemId: "CICHEM-001",
    projection: OperaCatmosEndpointProjection.Detail,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type OperaCatmosEndpointProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical identifier (cichem_id) |
| <code>projection?</code> | <code>[OperaCatmosEndpointProjection](src/models/opera-catmos-endpoint-projection.ts)</code> | Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardOpera.hazardSearchOperaCatmosEndpointByCichemId(request)`

- **OnSuccess**: <code>[OperaCatmosEndpointProjectionResponse](src/models/unions/opera-catmos-endpoint-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdError](src/resources/hazard-opera.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardOpera.hazardSearchOperaCatmosEndpointByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;OperaCatmosEndpointProjectionResponse[], HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdError&gt;</code>, with `result.value` of type <code>[OperaCatmosEndpointProjectionResponse](src/models/unions/opera-catmos-endpoint-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchOperaCerappComparaEndpointByCichemId(request: HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;OperaCerappComparaEndpointProjectionResponse[], HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the given cichem_id.
Supports optional 'projection' query parameter to control response shape:
- detail (default): all fields including neighbor arrays
- cipher-compara: optimized fields for Navigator UI (includes neighbor arrays)
Returns an empty list when no records are found (not an error).


</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardOpera.hazardSearchOperaCerappComparaEndpointByCichemId({
    cichemId: "CICHEM-001",
    projection: OperaCerappComparaEndpointProjection.Detail,
  });
  // TODO: Handle 'response' of type OperaCerappComparaEndpointProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardOpera
  .hazardSearchOperaCerappComparaEndpointByCichemId({
    cichemId: "CICHEM-001",
    projection: OperaCerappComparaEndpointProjection.Detail,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type OperaCerappComparaEndpointProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical identifier (cichem_id) |
| <code>projection?</code> | <code>[OperaCerappComparaEndpointProjection](src/models/opera-cerapp-compara-endpoint-projection.ts)</code> | Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardOpera.hazardSearchOperaCerappComparaEndpointByCichemId(request)`

- **OnSuccess**: <code>[OperaCerappComparaEndpointProjectionResponse](src/models/unions/opera-cerapp-compara-endpoint-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdError](src/resources/hazard-opera.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardOpera.hazardSearchOperaCerappComparaEndpointByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;OperaCerappComparaEndpointProjectionResponse[], HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdError&gt;</code>, with `result.value` of type <code>[OperaCerappComparaEndpointProjectionResponse](src/models/unions/opera-cerapp-compara-endpoint-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## HazardModelsSummary

> Source: [HazardModelsSummary](src/resources/hazard-models-summary.ts)

<details>
<summary><code>hazardSearchModelsExecSummaryByCichemId(request: HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ModelsExecSummaryResponse[], HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns a fixed-shape executive summary (always 5 rows) indicating data presence and result classification for the following hazard models: ToxCast AR pathway model 2017, ToxCast ER pathway model 2017, OPERA COMPARA, OPERA CERAPP, and OPERA CATMoS. Each row's 'present' is 1 when a positive (bioactivity models) or reliable (structure-based models) result is found, otherwise 0.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardModelsSummary.hazardSearchModelsExecSummaryByCichemId({
    cichemId: "CICHEM000249409",
  });
  // TODO: Handle 'response' of type ModelsExecSummaryResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardModelsSummary
  .hazardSearchModelsExecSummaryByCichemId({ cichemId: "CICHEM000249409" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ModelsExecSummaryResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardModelsSummary.hazardSearchModelsExecSummaryByCichemId(request)`

- **OnSuccess**: <code>[ModelsExecSummaryResponse](src/models/models-exec-summary-response.ts)[]</code>
- **OnError**: throws <code>[HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdError](src/resources/hazard-models-summary.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardModelsSummary.hazardSearchModelsExecSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ModelsExecSummaryResponse[], HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[ModelsExecSummaryResponse](src/models/models-exec-summary-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## HazardToxCast

> Source: [HazardToxCast](src/resources/hazard-tox-cast.ts)

<details>
<summary><code>hazardBatchSearchToxcastArPathwayModelByCichemId(request: HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ToxcastArPathwayModelProjectionResponse[], HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns ToxCast androgen receptor pathway model predictions for multiple CIChem identifiers.
Supports optional 'projection' query parameter.
Allowed projection values: detail (default), cipher-toxcast-ar.
Maximum batch size is 1000.


</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardToxCast.hazardBatchSearchToxcastArPathwayModelByCichemId({
    projection: ToxcastArPathwayModelProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type ToxcastArPathwayModelProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardToxCast
  .hazardBatchSearchToxcastArPathwayModelByCichemId({
    projection: ToxcastArPathwayModelProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ToxcastArPathwayModelProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[ToxcastArPathwayModelProjection](src/models/toxcast-ar-pathway-model-projection.ts)</code> | Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |
| <code>body</code> | <code>[ToxcastArPathwayModelBatchRequest](src/models/toxcast-ar-pathway-model-batch-request.ts)</code> | Batch request containing CIChem IDs |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardToxCast.hazardBatchSearchToxcastArPathwayModelByCichemId(request)`

- **OnSuccess**: <code>[ToxcastArPathwayModelProjectionResponse](src/models/unions/toxcast-ar-pathway-model-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdError](src/resources/hazard-tox-cast.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardToxCast.hazardBatchSearchToxcastArPathwayModelByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ToxcastArPathwayModelProjectionResponse[], HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdError&gt;</code>, with `result.value` of type <code>[ToxcastArPathwayModelProjectionResponse](src/models/unions/toxcast-ar-pathway-model-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardBatchSearchToxcastErPathwayModelByCichemId(request: HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ToxcastErPathwayModelProjectionResponse[], HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns ToxCast estrogen receptor pathway model predictions for multiple CIChem identifiers. Supports optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-er. Maximum batch size is 1000.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardToxCast.hazardBatchSearchToxcastErPathwayModelByCichemId({
    projection: ToxcastErPathwayModelProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type ToxcastErPathwayModelProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardToxCast
  .hazardBatchSearchToxcastErPathwayModelByCichemId({
    projection: ToxcastErPathwayModelProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ToxcastErPathwayModelProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[ToxcastErPathwayModelProjection](src/models/toxcast-er-pathway-model-projection.ts)</code> | Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |
| <code>body</code> | <code>[ToxcastErPathwayModelBatchRequest](src/models/toxcast-er-pathway-model-batch-request.ts)</code> | Batch request containing CIChem IDs |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardToxCast.hazardBatchSearchToxcastErPathwayModelByCichemId(request)`

- **OnSuccess**: <code>[ToxcastErPathwayModelProjectionResponse](src/models/unions/toxcast-er-pathway-model-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdError](src/resources/hazard-tox-cast.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardToxCast.hazardBatchSearchToxcastErPathwayModelByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ToxcastErPathwayModelProjectionResponse[], HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdError&gt;</code>, with `result.value` of type <code>[ToxcastErPathwayModelProjectionResponse](src/models/unions/toxcast-er-pathway-model-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListToxcastArPathwayModel(request?: HazardToxCast.HazardListToxcastArPathwayModelRequest, options?: RequestOptions): ApiPromise&lt;ToxcastArPathwayModelListResponse, HazardToxCast.HazardListToxcastArPathwayModelError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardToxCast.hazardListToxcastArPathwayModel();
  // TODO: Handle 'response' of type ToxcastArPathwayModelListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardToxCast.HazardListToxcastArPathwayModelError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardToxCast.hazardListToxcastArPathwayModel().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ToxcastArPathwayModelListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardToxCast.hazardListToxcastArPathwayModel(request)`

- **OnSuccess**: <code>[ToxcastArPathwayModelListResponse](src/models/toxcast-ar-pathway-model-list-response.ts)</code>
- **OnError**: throws <code>[HazardToxCast.HazardListToxcastArPathwayModelError](src/resources/hazard-tox-cast.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardToxCast.hazardListToxcastArPathwayModel(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ToxcastArPathwayModelListResponse, HazardToxCast.HazardListToxcastArPathwayModelError&gt;</code>, with `result.value` of type <code>[ToxcastArPathwayModelListResponse](src/models/toxcast-ar-pathway-model-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListToxcastErPathwayModel(request?: HazardToxCast.HazardListToxcastErPathwayModelRequest, options?: RequestOptions): ApiPromise&lt;ToxcastErPathwayModelListResponse, HazardToxCast.HazardListToxcastErPathwayModelError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardToxCast.hazardListToxcastErPathwayModel();
  // TODO: Handle 'response' of type ToxcastErPathwayModelListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardToxCast.HazardListToxcastErPathwayModelError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardToxCast.hazardListToxcastErPathwayModel().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ToxcastErPathwayModelListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardToxCast.hazardListToxcastErPathwayModel(request)`

- **OnSuccess**: <code>[ToxcastErPathwayModelListResponse](src/models/toxcast-er-pathway-model-list-response.ts)</code>
- **OnError**: throws <code>[HazardToxCast.HazardListToxcastErPathwayModelError](src/resources/hazard-tox-cast.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardToxCast.hazardListToxcastErPathwayModel(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ToxcastErPathwayModelListResponse, HazardToxCast.HazardListToxcastErPathwayModelError&gt;</code>, with `result.value` of type <code>[ToxcastErPathwayModelListResponse](src/models/toxcast-er-pathway-model-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchToxcastArPathwayModelByCichemId(request: HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ToxcastArPathwayModelProjectionResponse[], HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all ToxCast androgen receptor pathway model predictions for the specified CIChem identifier.
Supports optional 'projection' query parameter to control response shape:
- detail (default): all fields including confidence intervals, cytotoxicity, and pseudo AC metrics
- cipher-toxcast-ar: flattened agonist and antagonist model results
Returns an empty list if no results are found.


</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardToxCast.hazardSearchToxcastArPathwayModelByCichemId({
    cichemId: "CICHEM_12345",
    projection: ToxcastArPathwayModelProjection.Detail,
  });
  // TODO: Handle 'response' of type ToxcastArPathwayModelProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardToxCast
  .hazardSearchToxcastArPathwayModelByCichemId({
    cichemId: "CICHEM_12345",
    projection: ToxcastArPathwayModelProjection.Detail,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ToxcastArPathwayModelProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem chemical identifier |
| <code>projection?</code> | <code>[ToxcastArPathwayModelProjection](src/models/toxcast-ar-pathway-model-projection.ts)</code> | Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardToxCast.hazardSearchToxcastArPathwayModelByCichemId(request)`

- **OnSuccess**: <code>[ToxcastArPathwayModelProjectionResponse](src/models/unions/toxcast-ar-pathway-model-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdError](src/resources/hazard-tox-cast.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardToxCast.hazardSearchToxcastArPathwayModelByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ToxcastArPathwayModelProjectionResponse[], HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdError&gt;</code>, with `result.value` of type <code>[ToxcastArPathwayModelProjectionResponse](src/models/unions/toxcast-ar-pathway-model-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchToxcastErPathwayModelByCichemId(request: HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ToxcastErPathwayModelProjectionResponse[], HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all ToxCast estrogen receptor pathway model predictions for the specified CIChem identifier.
Supports optional 'projection' query parameter to control response shape:
- detail (default): all fields including threshold values and references
- cipher-toxcast-er: fields for the Navigator UI
Returns an empty list if no results are found.


</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardToxCast.hazardSearchToxcastErPathwayModelByCichemId({
    cichemId: "CICHEM_12345",
    projection: ToxcastErPathwayModelProjection.Detail,
  });
  // TODO: Handle 'response' of type ToxcastErPathwayModelProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardToxCast
  .hazardSearchToxcastErPathwayModelByCichemId({
    cichemId: "CICHEM_12345",
    projection: ToxcastErPathwayModelProjection.Detail,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ToxcastErPathwayModelProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem chemical identifier |
| <code>projection?</code> | <code>[ToxcastErPathwayModelProjection](src/models/toxcast-er-pathway-model-projection.ts)</code> | Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardToxCast.hazardSearchToxcastErPathwayModelByCichemId(request)`

- **OnSuccess**: <code>[ToxcastErPathwayModelProjectionResponse](src/models/unions/toxcast-er-pathway-model-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdError](src/resources/hazard-tox-cast.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardToxCast.hazardSearchToxcastErPathwayModelByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ToxcastErPathwayModelProjectionResponse[], HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdError&gt;</code>, with `result.value` of type <code>[ToxcastErPathwayModelProjectionResponse](src/models/unions/toxcast-er-pathway-model-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## HazardHtpp

> Source: [HazardHtpp](src/resources/hazard-htpp.ts)

<details>
<summary><code>hazardBatchSearchHtppCategoryByCichemId(request: HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;HtppCategoryResponse[], HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTPP category records for a batch of Chemical Insights Unique Chemical IDs.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHtpp.hazardBatchSearchHtppCategoryByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type HtppCategoryResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHtpp
  .hazardBatchSearchHtppCategoryByCichemId({ body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] } })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HtppCategoryResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[HtppCategoryBatchRequest](src/models/htpp-category-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHtpp.hazardBatchSearchHtppCategoryByCichemId(request)`

- **OnSuccess**: <code>[HtppCategoryResponse](src/models/htpp-category-response.ts)[]</code>
- **OnError**: throws <code>[HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdError](src/resources/hazard-htpp.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHtpp.hazardBatchSearchHtppCategoryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HtppCategoryResponse[], HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdError&gt;</code>, with `result.value` of type <code>[HtppCategoryResponse](src/models/htpp-category-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardBatchSearchHtppFeatureByCichemId(request: HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;HtppFeatureProjectionResponse[], HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTPP feature records for a batch of Chemical Insights Unique Chemical IDs. Supported projections: detail (default), cipher-htpp-feature.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHtpp.hazardBatchSearchHtppFeatureByCichemId({
    projection: HtppFeatureProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type HtppFeatureProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHtpp
  .hazardBatchSearchHtppFeatureByCichemId({
    projection: HtppFeatureProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HtppFeatureProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[HtppFeatureProjection](src/models/htpp-feature-projection.ts)</code> | Response projection. Allowed values: detail (default) or cipher-htpp-feature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |
| <code>body</code> | <code>[HtppFeatureBatchRequest](src/models/htpp-feature-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHtpp.hazardBatchSearchHtppFeatureByCichemId(request)`

- **OnSuccess**: <code>[HtppFeatureProjectionResponse](src/models/unions/htpp-feature-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdError](src/resources/hazard-htpp.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHtpp.hazardBatchSearchHtppFeatureByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HtppFeatureProjectionResponse[], HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdError&gt;</code>, with `result.value` of type <code>[HtppFeatureProjectionResponse](src/models/unions/htpp-feature-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardBatchSearchHtppPodByCichemId(request: HazardHtpp.HazardBatchSearchHtppPodByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;HtppPodProjectionResponse[], HazardHtpp.HazardBatchSearchHtppPodByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTPP POD records for a batch of Chemical Insights Unique Chemical IDs. Supported projections: detail (default), cipher-pod.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHtpp.hazardBatchSearchHtppPodByCichemId({
    projection: HtppPodProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type HtppPodProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardHtpp.HazardBatchSearchHtppPodByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHtpp
  .hazardBatchSearchHtppPodByCichemId({
    projection: HtppPodProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HtppPodProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[HtppPodProjection](src/models/htpp-pod-projection.ts)</code> | Response projection. Allowed values: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |
| <code>body</code> | <code>[HtppPodBatchRequest](src/models/htpp-pod-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHtpp.hazardBatchSearchHtppPodByCichemId(request)`

- **OnSuccess**: <code>[HtppPodProjectionResponse](src/models/unions/htpp-pod-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardHtpp.HazardBatchSearchHtppPodByCichemIdError](src/resources/hazard-htpp.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHtpp.hazardBatchSearchHtppPodByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HtppPodProjectionResponse[], HazardHtpp.HazardBatchSearchHtppPodByCichemIdError&gt;</code>, with `result.value` of type <code>[HtppPodProjectionResponse](src/models/unions/htpp-pod-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListHtppCategory(request?: HazardHtpp.HazardListHtppCategoryRequest, options?: RequestOptions): ApiPromise&lt;HtppCategoryListResponse, HazardHtpp.HazardListHtppCategoryError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full HTPP category records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHtpp.hazardListHtppCategory();
  // TODO: Handle 'response' of type HtppCategoryListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardHtpp.HazardListHtppCategoryError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHtpp.hazardListHtppCategory().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HtppCategoryListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHtpp.hazardListHtppCategory(request)`

- **OnSuccess**: <code>[HtppCategoryListResponse](src/models/htpp-category-list-response.ts)</code>
- **OnError**: throws <code>[HazardHtpp.HazardListHtppCategoryError](src/resources/hazard-htpp.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHtpp.hazardListHtppCategory(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HtppCategoryListResponse, HazardHtpp.HazardListHtppCategoryError&gt;</code>, with `result.value` of type <code>[HtppCategoryListResponse](src/models/htpp-category-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListHtppFeature(request?: HazardHtpp.HazardListHtppFeatureRequest, options?: RequestOptions): ApiPromise&lt;HtppFeatureListResponse, HazardHtpp.HazardListHtppFeatureError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full HTPP feature records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHtpp.hazardListHtppFeature();
  // TODO: Handle 'response' of type HtppFeatureListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardHtpp.HazardListHtppFeatureError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHtpp.hazardListHtppFeature().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HtppFeatureListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHtpp.hazardListHtppFeature(request)`

- **OnSuccess**: <code>[HtppFeatureListResponse](src/models/htpp-feature-list-response.ts)</code>
- **OnError**: throws <code>[HazardHtpp.HazardListHtppFeatureError](src/resources/hazard-htpp.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHtpp.hazardListHtppFeature(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HtppFeatureListResponse, HazardHtpp.HazardListHtppFeatureError&gt;</code>, with `result.value` of type <code>[HtppFeatureListResponse](src/models/htpp-feature-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListHtppPod(request?: HazardHtpp.HazardListHtppPodRequest, options?: RequestOptions): ApiPromise&lt;HtppPodListResponse, HazardHtpp.HazardListHtppPodError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full HTPP POD records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHtpp.hazardListHtppPod();
  // TODO: Handle 'response' of type HtppPodListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardHtpp.HazardListHtppPodError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHtpp.hazardListHtppPod().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HtppPodListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHtpp.hazardListHtppPod(request)`

- **OnSuccess**: <code>[HtppPodListResponse](src/models/htpp-pod-list-response.ts)</code>
- **OnError**: throws <code>[HazardHtpp.HazardListHtppPodError](src/resources/hazard-htpp.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHtpp.hazardListHtppPod(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HtppPodListResponse, HazardHtpp.HazardListHtppPodError&gt;</code>, with `result.value` of type <code>[HtppPodListResponse](src/models/htpp-pod-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchHtppCategoryByCichemId(request: HazardHtpp.HazardSearchHtppCategoryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;HtppCategoryResponse[], HazardHtpp.HazardSearchHtppCategoryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTPP category records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHtpp.hazardSearchHtppCategoryByCichemId({
    cichemId: "CICHEM010365120",
  });
  // TODO: Handle 'response' of type HtppCategoryResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardHtpp.HazardSearchHtppCategoryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHtpp
  .hazardSearchHtppCategoryByCichemId({ cichemId: "CICHEM010365120" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HtppCategoryResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Unique Chemical ID |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHtpp.hazardSearchHtppCategoryByCichemId(request)`

- **OnSuccess**: <code>[HtppCategoryResponse](src/models/htpp-category-response.ts)[]</code>
- **OnError**: throws <code>[HazardHtpp.HazardSearchHtppCategoryByCichemIdError](src/resources/hazard-htpp.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHtpp.hazardSearchHtppCategoryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HtppCategoryResponse[], HazardHtpp.HazardSearchHtppCategoryByCichemIdError&gt;</code>, with `result.value` of type <code>[HtppCategoryResponse](src/models/htpp-category-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchHtppFeatureByCichemId(request: HazardHtpp.HazardSearchHtppFeatureByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;HtppFeatureProjectionResponse[], HazardHtpp.HazardSearchHtppFeatureByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTPP feature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHtpp.hazardSearchHtppFeatureByCichemId({ cichemId: "CICHEM010365120" });
  // TODO: Handle 'response' of type HtppFeatureProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardHtpp.HazardSearchHtppFeatureByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHtpp
  .hazardSearchHtppFeatureByCichemId({ cichemId: "CICHEM010365120" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HtppFeatureProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Unique Chemical ID |
| <code>projection?</code> | <code>[HtppFeatureProjection](src/models/htpp-feature-projection.ts)</code> | Response projection: detail (default) or cipher-htpp-feature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHtpp.hazardSearchHtppFeatureByCichemId(request)`

- **OnSuccess**: <code>[HtppFeatureProjectionResponse](src/models/unions/htpp-feature-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardHtpp.HazardSearchHtppFeatureByCichemIdError](src/resources/hazard-htpp.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHtpp.hazardSearchHtppFeatureByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HtppFeatureProjectionResponse[], HazardHtpp.HazardSearchHtppFeatureByCichemIdError&gt;</code>, with `result.value` of type <code>[HtppFeatureProjectionResponse](src/models/unions/htpp-feature-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchHtppPodByCichemId(request: HazardHtpp.HazardSearchHtppPodByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;HtppPodProjectionResponse[], HazardHtpp.HazardSearchHtppPodByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTPP POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHtpp.hazardSearchHtppPodByCichemId({ cichemId: "CICHEM010365120" });
  // TODO: Handle 'response' of type HtppPodProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardHtpp.HazardSearchHtppPodByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHtpp
  .hazardSearchHtppPodByCichemId({ cichemId: "CICHEM010365120" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HtppPodProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Unique Chemical ID |
| <code>projection?</code> | <code>[HtppPodProjection](src/models/htpp-pod-projection.ts)</code> | Response projection: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHtpp.hazardSearchHtppPodByCichemId(request)`

- **OnSuccess**: <code>[HtppPodProjectionResponse](src/models/unions/htpp-pod-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardHtpp.HazardSearchHtppPodByCichemIdError](src/resources/hazard-htpp.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHtpp.hazardSearchHtppPodByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HtppPodProjectionResponse[], HazardHtpp.HazardSearchHtppPodByCichemIdError&gt;</code>, with `result.value` of type <code>[HtppPodProjectionResponse](src/models/unions/htpp-pod-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## HazardHttr

> Source: [HazardHttr](src/resources/hazard-httr.ts)

<details>
<summary><code>hazardBatchSearchHttrPodByCichemId(request: HazardHttr.HazardBatchSearchHttrPodByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;HttrPodProjectionResponse[], HazardHttr.HazardBatchSearchHttrPodByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTTR POD records for a batch of Chemical Insights Unique Chemical IDs.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHttr.hazardBatchSearchHttrPodByCichemId({
    projection: HttrPodProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type HttrPodProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardHttr.HazardBatchSearchHttrPodByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHttr
  .hazardBatchSearchHttrPodByCichemId({
    projection: HttrPodProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HttrPodProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[HttrPodProjection](src/models/httr-pod-projection.ts)</code> | Response projection. Allowed values: detail (default) or cipher-httr-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |
| <code>body</code> | <code>[HttrPodBatchRequest](src/models/httr-pod-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHttr.hazardBatchSearchHttrPodByCichemId(request)`

- **OnSuccess**: <code>[HttrPodProjectionResponse](src/models/unions/httr-pod-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardHttr.HazardBatchSearchHttrPodByCichemIdError](src/resources/hazard-httr.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHttr.hazardBatchSearchHttrPodByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HttrPodProjectionResponse[], HazardHttr.HazardBatchSearchHttrPodByCichemIdError&gt;</code>, with `result.value` of type <code>[HttrPodProjectionResponse](src/models/unions/httr-pod-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardBatchSearchHttrSignatureByCichemId(request: HazardHttr.HazardBatchSearchHttrSignatureByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;HttrSignatureProjectionResponse[], HazardHttr.HazardBatchSearchHttrSignatureByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTTR signature records for a batch of Chemical Insights Unique Chemical IDs. The 'cipher-httr-signature' projection returns a wrapper with signatures and celltype nodes.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHttr.hazardBatchSearchHttrSignatureByCichemId({
    projection: HttrSignatureProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type HttrSignatureProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardHttr.HazardBatchSearchHttrSignatureByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHttr
  .hazardBatchSearchHttrSignatureByCichemId({
    projection: HttrSignatureProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HttrSignatureProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[HttrSignatureProjection](src/models/httr-signature-projection.ts)</code> | Response projection. Allowed values: detail (default) or cipher-httr-signature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |
| <code>body</code> | <code>[HttrSignatureBatchRequest](src/models/httr-signature-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHttr.hazardBatchSearchHttrSignatureByCichemId(request)`

- **OnSuccess**: <code>[HttrSignatureProjectionResponse](src/models/unions/httr-signature-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardHttr.HazardBatchSearchHttrSignatureByCichemIdError](src/resources/hazard-httr.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHttr.hazardBatchSearchHttrSignatureByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HttrSignatureProjectionResponse[], HazardHttr.HazardBatchSearchHttrSignatureByCichemIdError&gt;</code>, with `result.value` of type <code>[HttrSignatureProjectionResponse](src/models/unions/httr-signature-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListHttrPod(request?: HazardHttr.HazardListHttrPodRequest, options?: RequestOptions): ApiPromise&lt;HttrPodListResponse, HazardHttr.HazardListHttrPodError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full HTTR POD records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHttr.hazardListHttrPod();
  // TODO: Handle 'response' of type HttrPodListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardHttr.HazardListHttrPodError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHttr.hazardListHttrPod().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HttrPodListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHttr.hazardListHttrPod(request)`

- **OnSuccess**: <code>[HttrPodListResponse](src/models/httr-pod-list-response.ts)</code>
- **OnError**: throws <code>[HazardHttr.HazardListHttrPodError](src/resources/hazard-httr.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHttr.hazardListHttrPod(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HttrPodListResponse, HazardHttr.HazardListHttrPodError&gt;</code>, with `result.value` of type <code>[HttrPodListResponse](src/models/httr-pod-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListHttrSignature(request?: HazardHttr.HazardListHttrSignatureRequest, options?: RequestOptions): ApiPromise&lt;HttrSignatureListResponse, HazardHttr.HazardListHttrSignatureError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full HTTR signature records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHttr.hazardListHttrSignature();
  // TODO: Handle 'response' of type HttrSignatureListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardHttr.HazardListHttrSignatureError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHttr.hazardListHttrSignature().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HttrSignatureListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHttr.hazardListHttrSignature(request)`

- **OnSuccess**: <code>[HttrSignatureListResponse](src/models/httr-signature-list-response.ts)</code>
- **OnError**: throws <code>[HazardHttr.HazardListHttrSignatureError](src/resources/hazard-httr.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHttr.hazardListHttrSignature(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HttrSignatureListResponse, HazardHttr.HazardListHttrSignatureError&gt;</code>, with `result.value` of type <code>[HttrSignatureListResponse](src/models/httr-signature-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchHttrPodByCichemId(request: HazardHttr.HazardSearchHttrPodByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;HttrPodProjectionResponse[], HazardHttr.HazardSearchHttrPodByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTTR POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHttr.hazardSearchHttrPodByCichemId({ cichemId: "CICHEM010365120" });
  // TODO: Handle 'response' of type HttrPodProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardHttr.HazardSearchHttrPodByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHttr
  .hazardSearchHttrPodByCichemId({ cichemId: "CICHEM010365120" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HttrPodProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Unique Chemical ID |
| <code>projection?</code> | <code>[HttrPodProjection](src/models/httr-pod-projection.ts)</code> | Response projection: detail (default) or cipher-httr-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHttr.hazardSearchHttrPodByCichemId(request)`

- **OnSuccess**: <code>[HttrPodProjectionResponse](src/models/unions/httr-pod-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardHttr.HazardSearchHttrPodByCichemIdError](src/resources/hazard-httr.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHttr.hazardSearchHttrPodByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HttrPodProjectionResponse[], HazardHttr.HazardSearchHttrPodByCichemIdError&gt;</code>, with `result.value` of type <code>[HttrPodProjectionResponse](src/models/unions/httr-pod-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchHttrSignatureByCichemId(request: HazardHttr.HazardSearchHttrSignatureByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;HttrSignatureProjectionResponse[], HazardHttr.HazardSearchHttrSignatureByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTTR signature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardHttr.hazardSearchHttrSignatureByCichemId({
    cichemId: "CICHEM010365120",
  });
  // TODO: Handle 'response' of type HttrSignatureProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type HazardHttr.HazardSearchHttrSignatureByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardHttr
  .hazardSearchHttrSignatureByCichemId({ cichemId: "CICHEM010365120" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HttrSignatureProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Unique Chemical ID |
| <code>projection?</code> | <code>[HttrSignatureProjection](src/models/httr-signature-projection.ts)</code> | Response projection: detail (default) or cipher-httr-signature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardHttr.hazardSearchHttrSignatureByCichemId(request)`

- **OnSuccess**: <code>[HttrSignatureProjectionResponse](src/models/unions/httr-signature-projection-response.ts)[]</code>
- **OnError**: throws <code>[HazardHttr.HazardSearchHttrSignatureByCichemIdError](src/resources/hazard-httr.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardHttr.hazardSearchHttrSignatureByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HttrSignatureProjectionResponse[], HazardHttr.HazardSearchHttrSignatureByCichemIdError&gt;</code>, with `result.value` of type <code>[HttrSignatureProjectionResponse](src/models/unions/httr-signature-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## HazardSkinSensitization

> Source: [HazardSkinSensitization](src/resources/hazard-skin-sensitization.ts)

<details>
<summary><code>hazardBatchSearchSkinSensitizationByCichemId(request: HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;SkinSensitizationSummarySearchResponse, HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all skin sensitization records for a batch of Chemical Insights Unique Chemical IDs. Results have no guaranteed order.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardSkinSensitization.hazardBatchSearchSkinSensitizationByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type SkinSensitizationSummarySearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardSkinSensitization
  .hazardBatchSearchSkinSensitizationByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type SkinSensitizationSummarySearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[SkinSensitizationByCichemIdBatchRequest](src/models/skin-sensitization-by-cichem-id-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardSkinSensitization.hazardBatchSearchSkinSensitizationByCichemId(request)`

- **OnSuccess**: <code>[SkinSensitizationSummarySearchResponse](src/models/skin-sensitization-summary-search-response.ts)</code>
- **OnError**: throws <code>[HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdError](src/resources/hazard-skin-sensitization.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardSkinSensitization.hazardBatchSearchSkinSensitizationByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;SkinSensitizationSummarySearchResponse, HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdError&gt;</code>, with `result.value` of type <code>[SkinSensitizationSummarySearchResponse](src/models/skin-sensitization-summary-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListSkinSensitization(request?: HazardSkinSensitization.HazardListSkinSensitizationRequest, options?: RequestOptions): ApiPromise&lt;SkinSensitizationListResponse, HazardSkinSensitization.HazardListSkinSensitizationError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns skin sensitization records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardSkinSensitization.hazardListSkinSensitization();
  // TODO: Handle 'response' of type SkinSensitizationListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardSkinSensitization.HazardListSkinSensitizationError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardSkinSensitization.hazardListSkinSensitization().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type SkinSensitizationListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardSkinSensitization.hazardListSkinSensitization(request)`

- **OnSuccess**: <code>[SkinSensitizationListResponse](src/models/skin-sensitization-list-response.ts)</code>
- **OnError**: throws <code>[HazardSkinSensitization.HazardListSkinSensitizationError](src/resources/hazard-skin-sensitization.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardSkinSensitization.hazardListSkinSensitization(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;SkinSensitizationListResponse, HazardSkinSensitization.HazardListSkinSensitizationError&gt;</code>, with `result.value` of type <code>[SkinSensitizationListResponse](src/models/skin-sensitization-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchSkinSensitization(request: HazardSkinSensitization.HazardSearchSkinSensitizationRequest, options?: RequestOptions): ApiPromise&lt;SkinSensitizationSummarySearchResponse, HazardSkinSensitization.HazardSearchSkinSensitizationError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all skin sensitization records filtered by cichem_id. Results have no guaranteed order.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardSkinSensitization.hazardSearchSkinSensitization({
    cichemId: "CICHEM000278713",
  });
  // TODO: Handle 'response' of type SkinSensitizationSummarySearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardSkinSensitization.HazardSearchSkinSensitizationError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardSkinSensitization
  .hazardSearchSkinSensitization({ cichemId: "CICHEM000278713" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type SkinSensitizationSummarySearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Unique Chemical ID |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardSkinSensitization.hazardSearchSkinSensitization(request)`

- **OnSuccess**: <code>[SkinSensitizationSummarySearchResponse](src/models/skin-sensitization-summary-search-response.ts)</code>
- **OnError**: throws <code>[HazardSkinSensitization.HazardSearchSkinSensitizationError](src/resources/hazard-skin-sensitization.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardSkinSensitization.hazardSearchSkinSensitization(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;SkinSensitizationSummarySearchResponse, HazardSkinSensitization.HazardSearchSkinSensitizationError&gt;</code>, with `result.value` of type <code>[SkinSensitizationSummarySearchResponse](src/models/skin-sensitization-summary-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchSkinSensitizationByCichemId(request: HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;SkinSensitizationSummarySearchResponse, HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all skin sensitization records for one Chemical Insights Unique Chemical ID. Results have no guaranteed order. Empty matches return data=[].

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardSkinSensitization.hazardSearchSkinSensitizationByCichemId({
    cichemId: "CICHEM000278713",
  });
  // TODO: Handle 'response' of type SkinSensitizationSummarySearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardSkinSensitization
  .hazardSearchSkinSensitizationByCichemId({ cichemId: "CICHEM000278713" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type SkinSensitizationSummarySearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Unique Chemical ID |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardSkinSensitization.hazardSearchSkinSensitizationByCichemId(request)`

- **OnSuccess**: <code>[SkinSensitizationSummarySearchResponse](src/models/skin-sensitization-summary-search-response.ts)</code>
- **OnError**: throws <code>[HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdError](src/resources/hazard-skin-sensitization.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardSkinSensitization.hazardSearchSkinSensitizationByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;SkinSensitizationSummarySearchResponse, HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdError&gt;</code>, with `result.value` of type <code>[SkinSensitizationSummarySearchResponse](src/models/skin-sensitization-summary-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssayAnnotation

> Source: [HazardAssayAnnotation](src/resources/hazard-assay-annotation.ts)

<details>
<summary><code>hazardListAssayAnnotation(request?: HazardAssayAnnotation.HazardListAssayAnnotationRequest, options?: RequestOptions): ApiPromise&lt;AssayAnnotationListResponse, HazardAssayAnnotation.HazardListAssayAnnotationError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Assay Annotation records ordered by id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayAnnotation.hazardListAssayAnnotation({ limit: 1000 });
  // TODO: Handle 'response' of type AssayAnnotationListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayAnnotation.HazardListAssayAnnotationError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayAnnotation.hazardListAssayAnnotation({ limit: 1000 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type AssayAnnotationListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayAnnotation.hazardListAssayAnnotation(request)`

- **OnSuccess**: <code>[AssayAnnotationListResponse](src/models/assay-annotation-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssayAnnotation.HazardListAssayAnnotationError](src/resources/hazard-assay-annotation.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayAnnotation.hazardListAssayAnnotation(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;AssayAnnotationListResponse, HazardAssayAnnotation.HazardListAssayAnnotationError&gt;</code>, with `result.value` of type <code>[AssayAnnotationListResponse](src/models/assay-annotation-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListAssayList(request?: HazardAssayAnnotation.HazardListAssayListRequest, options?: RequestOptions): ApiPromise&lt;AssayListListResponse, HazardAssayAnnotation.HazardListAssayListError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Assay Lists records ordered by id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayAnnotation.hazardListAssayList({ limit: 1000 });
  // TODO: Handle 'response' of type AssayListListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayAnnotation.HazardListAssayListError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayAnnotation.hazardListAssayList({ limit: 1000 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type AssayListListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayAnnotation.hazardListAssayList(request)`

- **OnSuccess**: <code>[AssayListListResponse](src/models/assay-list-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssayAnnotation.HazardListAssayListError](src/resources/hazard-assay-annotation.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayAnnotation.hazardListAssayList(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;AssayListListResponse, HazardAssayAnnotation.HazardListAssayListError&gt;</code>, with `result.value` of type <code>[AssayListListResponse](src/models/assay-list-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchAssayAnnotationByAeid(request: HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidRequest, options?: RequestOptions): ApiPromise&lt;AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay annotation records for an invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByAeid({ aeid: 2112 });
  // TODO: Handle 'response' of type AssayAnnotationSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayAnnotation
  .hazardSearchAssayAnnotationByAeid({ aeid: 2112 })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type AssayAnnotationSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>number</code> | invitrodb assay endpoint id (aeid) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByAeid(request)`

- **OnSuccess**: <code>[AssayAnnotationSearchResponse](src/models/assay-annotation-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidError](src/resources/hazard-assay-annotation.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByAeid(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidError&gt;</code>, with `result.value` of type <code>[AssayAnnotationSearchResponse](src/models/assay-annotation-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchAssayAnnotationByAssayName(request: HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameRequest, options?: RequestOptions): ApiPromise&lt;AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay annotation records matching a human-readable assay name (case-insensitive).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByAssayName({
    assayName: "TOX21_AChE_Fluor_Antagonist",
  });
  // TODO: Handle 'response' of type AssayAnnotationSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayAnnotation
  .hazardSearchAssayAnnotationByAssayName({ assayName: "TOX21_AChE_Fluor_Antagonist" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type AssayAnnotationSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>assayName</code> | <code>string</code> | Human-readable assay name (case-insensitive) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByAssayName(request)`

- **OnSuccess**: <code>[AssayAnnotationSearchResponse](src/models/assay-annotation-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameError](src/resources/hazard-assay-annotation.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByAssayName(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameError&gt;</code>, with `result.value` of type <code>[AssayAnnotationSearchResponse](src/models/assay-annotation-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchAssayAnnotationByNcbiTaxonId(request: HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdRequest, options?: RequestOptions): ApiPromise&lt;AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay annotation records for a NCBI taxonomy id of the assay organism.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByNcbiTaxonId({
    ncbiTaxonId: 9606,
  });
  // TODO: Handle 'response' of type AssayAnnotationSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayAnnotation
  .hazardSearchAssayAnnotationByNcbiTaxonId({ ncbiTaxonId: 9606 })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type AssayAnnotationSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>ncbiTaxonId</code> | <code>number</code> | NCBI taxonomy id of the assay organism |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByNcbiTaxonId(request)`

- **OnSuccess**: <code>[AssayAnnotationSearchResponse](src/models/assay-annotation-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdError](src/resources/hazard-assay-annotation.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByNcbiTaxonId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdError&gt;</code>, with `result.value` of type <code>[AssayAnnotationSearchResponse](src/models/assay-annotation-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchAssayAnnotationByOfficialSymbol(request: HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolRequest, options?: RequestOptions): ApiPromise&lt;AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay annotation records whose semicolon-delimited official gene symbol list contains the given symbol (case-insensitive, partial match).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByOfficialSymbol({
    symbol: "ACHE",
  });
  // TODO: Handle 'response' of type AssayAnnotationSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayAnnotation
  .hazardSearchAssayAnnotationByOfficialSymbol({ symbol: "ACHE" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type AssayAnnotationSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>symbol</code> | <code>string</code> | Official gene symbol to search for within the semicolon-delimited gene symbol list (case-insensitive, partial match) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByOfficialSymbol(request)`

- **OnSuccess**: <code>[AssayAnnotationSearchResponse](src/models/assay-annotation-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolError](src/resources/hazard-assay-annotation.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByOfficialSymbol(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolError&gt;</code>, with `result.value` of type <code>[AssayAnnotationSearchResponse](src/models/assay-annotation-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchAssayAnnotationByTissue(request: HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueRequest, options?: RequestOptions): ApiPromise&lt;AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay annotation records matching a tissue of origin (case-insensitive).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByTissue({ tissue: "bone" });
  // TODO: Handle 'response' of type AssayAnnotationSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayAnnotation
  .hazardSearchAssayAnnotationByTissue({ tissue: "bone" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type AssayAnnotationSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>tissue</code> | <code>string</code> | Tissue of origin for the assay system (case-insensitive) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByTissue(request)`

- **OnSuccess**: <code>[AssayAnnotationSearchResponse](src/models/assay-annotation-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueError](src/resources/hazard-assay-annotation.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayAnnotation.hazardSearchAssayAnnotationByTissue(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueError&gt;</code>, with `result.value` of type <code>[AssayAnnotationSearchResponse](src/models/assay-annotation-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchAssayListByAeid(request: HazardAssayAnnotation.HazardSearchAssayListByAeidRequest, options?: RequestOptions): ApiPromise&lt;AssayListSearchResponse, HazardAssayAnnotation.HazardSearchAssayListByAeidError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay list records containing an invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayAnnotation.hazardSearchAssayListByAeid({ aeid: 1378 });
  // TODO: Handle 'response' of type AssayListSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayAnnotation.HazardSearchAssayListByAeidError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayAnnotation.hazardSearchAssayListByAeid({ aeid: 1378 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type AssayListSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>number</code> | invitrodb assay endpoint id (aeid) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayAnnotation.hazardSearchAssayListByAeid(request)`

- **OnSuccess**: <code>[AssayListSearchResponse](src/models/assay-list-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayAnnotation.HazardSearchAssayListByAeidError](src/resources/hazard-assay-annotation.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayAnnotation.hazardSearchAssayListByAeid(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;AssayListSearchResponse, HazardAssayAnnotation.HazardSearchAssayListByAeidError&gt;</code>, with `result.value` of type <code>[AssayListSearchResponse](src/models/assay-list-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchAssayListByName(request: HazardAssayAnnotation.HazardSearchAssayListByNameRequest, options?: RequestOptions): ApiPromise&lt;AssayListSearchResponse, HazardAssayAnnotation.HazardSearchAssayListByNameError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay list records matching an assay collection (list) name (case-insensitive).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayAnnotation.hazardSearchAssayListByName({
    name: "Developmental Toxicity",
  });
  // TODO: Handle 'response' of type AssayListSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayAnnotation.HazardSearchAssayListByNameError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayAnnotation
  .hazardSearchAssayListByName({ name: "Developmental Toxicity" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type AssayListSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>name</code> | <code>string</code> | Assay collection (list) name (case-insensitive) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayAnnotation.hazardSearchAssayListByName(request)`

- **OnSuccess**: <code>[AssayListSearchResponse](src/models/assay-list-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayAnnotation.HazardSearchAssayListByNameError](src/resources/hazard-assay-annotation.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayAnnotation.hazardSearchAssayListByName(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;AssayListSearchResponse, HazardAssayAnnotation.HazardSearchAssayListByNameError&gt;</code>, with `result.value` of type <code>[AssayListSearchResponse](src/models/assay-list-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssayBioactivity

> Source: [HazardAssayBioactivity](src/resources/hazard-assay-bioactivity.ts)

<details>
<summary><code>hazardListBioactivity(request?: HazardAssayBioactivity.HazardListBioactivityRequest, options?: RequestOptions): ApiPromise&lt;BioactivityListResponse, HazardAssayBioactivity.HazardListBioactivityError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayBioactivity.hazardListBioactivity({ limit: 1000 });
  // TODO: Handle 'response' of type BioactivityListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayBioactivity.HazardListBioactivityError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayBioactivity.hazardListBioactivity({ limit: 1000 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type BioactivityListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayBioactivity.hazardListBioactivity(request)`

- **OnSuccess**: <code>[BioactivityListResponse](src/models/bioactivity-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssayBioactivity.HazardListBioactivityError](src/resources/hazard-assay-bioactivity.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayBioactivity.hazardListBioactivity(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;BioactivityListResponse, HazardAssayBioactivity.HazardListBioactivityError&gt;</code>, with `result.value` of type <code>[BioactivityListResponse](src/models/bioactivity-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListBioactivityAssayList(request?: HazardAssayBioactivity.HazardListBioactivityAssayListRequest, options?: RequestOptions): ApiPromise&lt;BioactivityAssayListListResponse, HazardAssayBioactivity.HazardListBioactivityAssayListError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Bioactivity By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayBioactivity.hazardListBioactivityAssayList({ limit: 1000 });
  // TODO: Handle 'response' of type BioactivityAssayListListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayBioactivity.HazardListBioactivityAssayListError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayBioactivity
  .hazardListBioactivityAssayList({ limit: 1000 })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type BioactivityAssayListListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayBioactivity.hazardListBioactivityAssayList(request)`

- **OnSuccess**: <code>[BioactivityAssayListListResponse](src/models/bioactivity-assay-list-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssayBioactivity.HazardListBioactivityAssayListError](src/resources/hazard-assay-bioactivity.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayBioactivity.hazardListBioactivityAssayList(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;BioactivityAssayListListResponse, HazardAssayBioactivity.HazardListBioactivityAssayListError&gt;</code>, with `result.value` of type <code>[BioactivityAssayListListResponse](src/models/bioactivity-assay-list-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListBioactivitySummary(request?: HazardAssayBioactivity.HazardListBioactivitySummaryRequest, options?: RequestOptions): ApiPromise&lt;BioactivitySummaryListResponse, HazardAssayBioactivity.HazardListBioactivitySummaryError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayBioactivity.hazardListBioactivitySummary({ limit: 1000 });
  // TODO: Handle 'response' of type BioactivitySummaryListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayBioactivity.HazardListBioactivitySummaryError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayBioactivity
  .hazardListBioactivitySummary({ limit: 1000 })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type BioactivitySummaryListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayBioactivity.hazardListBioactivitySummary(request)`

- **OnSuccess**: <code>[BioactivitySummaryListResponse](src/models/bioactivity-summary-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssayBioactivity.HazardListBioactivitySummaryError](src/resources/hazard-assay-bioactivity.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayBioactivity.hazardListBioactivitySummary(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;BioactivitySummaryListResponse, HazardAssayBioactivity.HazardListBioactivitySummaryError&gt;</code>, with `result.value` of type <code>[BioactivitySummaryListResponse](src/models/bioactivity-summary-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListBioactivitySummaryAssayList(request?: HazardAssayBioactivity.HazardListBioactivitySummaryAssayListRequest, options?: RequestOptions): ApiPromise&lt;BioactivitySummaryAssayListListResponse, HazardAssayBioactivity.HazardListBioactivitySummaryAssayListError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayBioactivity.hazardListBioactivitySummaryAssayList({ limit: 1000 });
  // TODO: Handle 'response' of type BioactivitySummaryAssayListListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayBioactivity.HazardListBioactivitySummaryAssayListError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayBioactivity
  .hazardListBioactivitySummaryAssayList({ limit: 1000 })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type BioactivitySummaryAssayListListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayBioactivity.hazardListBioactivitySummaryAssayList(request)`

- **OnSuccess**: <code>[BioactivitySummaryAssayListListResponse](src/models/bioactivity-summary-assay-list-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssayBioactivity.HazardListBioactivitySummaryAssayListError](src/resources/hazard-assay-bioactivity.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayBioactivity.hazardListBioactivitySummaryAssayList(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;BioactivitySummaryAssayListListResponse, HazardAssayBioactivity.HazardListBioactivitySummaryAssayListError&gt;</code>, with `result.value` of type <code>[BioactivitySummaryAssayListListResponse](src/models/bioactivity-summary-assay-list-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListMinimumBioactivity(request?: HazardAssayBioactivity.HazardListMinimumBioactivityRequest, options?: RequestOptions): ApiPromise&lt;MinimumBioactivityListResponse, HazardAssayBioactivity.HazardListMinimumBioactivityError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Minimum Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayBioactivity.hazardListMinimumBioactivity({ limit: 1000 });
  // TODO: Handle 'response' of type MinimumBioactivityListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayBioactivity.HazardListMinimumBioactivityError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayBioactivity
  .hazardListMinimumBioactivity({ limit: 1000 })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type MinimumBioactivityListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayBioactivity.hazardListMinimumBioactivity(request)`

- **OnSuccess**: <code>[MinimumBioactivityListResponse](src/models/minimum-bioactivity-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssayBioactivity.HazardListMinimumBioactivityError](src/resources/hazard-assay-bioactivity.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayBioactivity.hazardListMinimumBioactivity(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;MinimumBioactivityListResponse, HazardAssayBioactivity.HazardListMinimumBioactivityError&gt;</code>, with `result.value` of type <code>[MinimumBioactivityListResponse](src/models/minimum-bioactivity-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchBioactivityAssayListByCichemId(request: HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;BioactivityAssayListProjectionResponse, HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns bioactivity-by-assay-list records for the given CIChem checksum chemical identifier. Use the 'projection' parameter to select 'detail' (default, all columns), 'cipher-potency-assay-list' (compact AC50/cytotoxicity potency by assay list, representative high-confidence active hits only), or 'cipher-potency-tissue' (same, grouped by tissue).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayBioactivity.hazardSearchBioactivityAssayListByCichemId({
    cichemId: "CICHEM000201822",
    projection: BioactivityAssayListProjection.CipherPotencyAssayList,
  });
  // TODO: Handle 'response' of type BioactivityAssayListProjectionResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayBioactivity
  .hazardSearchBioactivityAssayListByCichemId({
    cichemId: "CICHEM000201822",
    projection: BioactivityAssayListProjection.CipherPotencyAssayList,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type BioactivityAssayListProjectionResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem checksum chemical identifier |
| <code>projection?</code> | <code>[BioactivityAssayListProjection](src/models/bioactivity-assay-list-projection.ts)</code> | Response projection. The uppercase enum names POTENCY_ASSAY_LIST and POTENCY_TISSUE are also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayBioactivity.hazardSearchBioactivityAssayListByCichemId(request)`

- **OnSuccess**: <code>[BioactivityAssayListProjectionResponse](src/models/unions/bioactivity-assay-list-projection-response.ts)</code>
- **OnError**: throws <code>[HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdError](src/resources/hazard-assay-bioactivity.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayBioactivity.hazardSearchBioactivityAssayListByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;BioactivityAssayListProjectionResponse, HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdError&gt;</code>, with `result.value` of type <code>[BioactivityAssayListProjectionResponse](src/models/unions/bioactivity-assay-list-projection-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchBioactivityByAeid(request: HazardAssayBioactivity.HazardSearchBioactivityByAeidRequest, options?: RequestOptions): ApiPromise&lt;BioactivitySearchResponse, HazardAssayBioactivity.HazardSearchBioactivityByAeidError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns bioactivity records for the given invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayBioactivity.hazardSearchBioactivityByAeid({ aeid: 2112 });
  // TODO: Handle 'response' of type BioactivitySearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayBioactivity.HazardSearchBioactivityByAeidError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayBioactivity
  .hazardSearchBioactivityByAeid({ aeid: 2112 })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type BioactivitySearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>number</code> | invitrodb assay endpoint id (aeid) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayBioactivity.hazardSearchBioactivityByAeid(request)`

- **OnSuccess**: <code>[BioactivitySearchResponse](src/models/bioactivity-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayBioactivity.HazardSearchBioactivityByAeidError](src/resources/hazard-assay-bioactivity.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayBioactivity.hazardSearchBioactivityByAeid(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;BioactivitySearchResponse, HazardAssayBioactivity.HazardSearchBioactivityByAeidError&gt;</code>, with `result.value` of type <code>[BioactivitySearchResponse](src/models/bioactivity-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchBioactivityByCichemId(request: HazardAssayBioactivity.HazardSearchBioactivityByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;BioactivityProjectionResponse, HazardAssayBioactivity.HazardSearchBioactivityByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns bioactivity records for the given CIChem checksum chemical identifier. Use the 'projection' parameter to select 'detail' (default, all columns) or 'cipher-potency-details' (compact potency/cytotoxicity/assay-annotation view).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayBioactivity.hazardSearchBioactivityByCichemId({
    cichemId: "CICHEM000201822",
    projection: BioactivityProjection.CipherPotencyDetails,
  });
  // TODO: Handle 'response' of type BioactivityProjectionResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayBioactivity.HazardSearchBioactivityByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayBioactivity
  .hazardSearchBioactivityByCichemId({
    cichemId: "CICHEM000201822",
    projection: BioactivityProjection.CipherPotencyDetails,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type BioactivityProjectionResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem checksum chemical identifier |
| <code>projection?</code> | <code>[BioactivityProjection](src/models/bioactivity-projection.ts)</code> | Projection to return: detail (default), cipher-potency-details. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayBioactivity.hazardSearchBioactivityByCichemId(request)`

- **OnSuccess**: <code>[BioactivityProjectionResponse](src/models/unions/bioactivity-projection-response.ts)</code>
- **OnError**: throws <code>[HazardAssayBioactivity.HazardSearchBioactivityByCichemIdError](src/resources/hazard-assay-bioactivity.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayBioactivity.hazardSearchBioactivityByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;BioactivityProjectionResponse, HazardAssayBioactivity.HazardSearchBioactivityByCichemIdError&gt;</code>, with `result.value` of type <code>[BioactivityProjectionResponse](src/models/unions/bioactivity-projection-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchBioactivitySummaryAssayListByCichemId(request: HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;BioactivitySummaryAssayListProjectionResponse, HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns bioactivity-summary-by-assay-list records for the given CIChem checksum chemical identifier. Supports the `cipher-lst-cov-histo` (assay-list screening coverage) and `cipher-lst-active-histo` (assay-list active endpoint counts) projections.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayBioactivity.hazardSearchBioactivitySummaryAssayListByCichemId({
    cichemId: "CICHEM000201822",
    projection: BioactivitySummaryAssayListProjection.CipherLstCovHisto,
  });
  // TODO: Handle 'response' of type BioactivitySummaryAssayListProjectionResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayBioactivity
  .hazardSearchBioactivitySummaryAssayListByCichemId({
    cichemId: "CICHEM000201822",
    projection: BioactivitySummaryAssayListProjection.CipherLstCovHisto,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type BioactivitySummaryAssayListProjectionResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem checksum chemical identifier |
| <code>projection?</code> | <code>[BioactivitySummaryAssayListProjection](src/models/bioactivity-summary-assay-list-projection.ts)</code> | Response projection. The uppercase enum names COVERAGE and ACTIVE are also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayBioactivity.hazardSearchBioactivitySummaryAssayListByCichemId(request)`

- **OnSuccess**: <code>[BioactivitySummaryAssayListProjectionResponse](src/models/unions/bioactivity-summary-assay-list-projection-response.ts)</code>
- **OnError**: throws <code>[HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdError](src/resources/hazard-assay-bioactivity.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayBioactivity.hazardSearchBioactivitySummaryAssayListByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;BioactivitySummaryAssayListProjectionResponse, HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdError&gt;</code>, with `result.value` of type <code>[BioactivitySummaryAssayListProjectionResponse](src/models/unions/bioactivity-summary-assay-list-projection-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchBioactivitySummaryByCichemId(request: HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;BioactivitySummaryProjectionResponse, HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns bioactivity summary records for the given CIChem checksum chemical identifier. Supports 'detail' (default, all columns), 'cipher-ta-exec-sum' (compact executive summary), and 'cipher-assay-summary' (chemistry-enriched summary for the Cipher UI) projections.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayBioactivity.hazardSearchBioactivitySummaryByCichemId({
    cichemId: "CICHEM000201822",
    projection: BioactivitySummaryProjection.CipherTaExecSum,
  });
  // TODO: Handle 'response' of type BioactivitySummaryProjectionResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayBioactivity
  .hazardSearchBioactivitySummaryByCichemId({
    cichemId: "CICHEM000201822",
    projection: BioactivitySummaryProjection.CipherTaExecSum,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type BioactivitySummaryProjectionResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem checksum chemical identifier |
| <code>projection?</code> | <code>[BioactivitySummaryProjection](src/models/bioactivity-summary-projection.ts)</code> | Response projection. Allowed values: detail (default, all columns), cipher-ta-exec-sum (compact executive summary), cipher-assay-summary (chemistry-enriched summary). The uppercase enum names CIPHER_PROJECTION and CIPHER are also accepted for this query parameter, including surrounding whitespace. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayBioactivity.hazardSearchBioactivitySummaryByCichemId(request)`

- **OnSuccess**: <code>[BioactivitySummaryProjectionResponse](src/models/unions/bioactivity-summary-projection-response.ts)</code>
- **OnError**: throws <code>[HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdError](src/resources/hazard-assay-bioactivity.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayBioactivity.hazardSearchBioactivitySummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;BioactivitySummaryProjectionResponse, HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[BioactivitySummaryProjectionResponse](src/models/unions/bioactivity-summary-projection-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchMinimumBioactivityByCichemId(request: HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;MinimumBioactivitySearchResponse, HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns minimum bioactivity records for the given CIChem checksum chemical identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayBioactivity.hazardSearchMinimumBioactivityByCichemId({
    cichemId: "CICHEM000201822",
  });
  // TODO: Handle 'response' of type MinimumBioactivitySearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayBioactivity
  .hazardSearchMinimumBioactivityByCichemId({ cichemId: "CICHEM000201822" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type MinimumBioactivitySearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem checksum chemical identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayBioactivity.hazardSearchMinimumBioactivityByCichemId(request)`

- **OnSuccess**: <code>[MinimumBioactivitySearchResponse](src/models/minimum-bioactivity-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdError](src/resources/hazard-assay-bioactivity.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayBioactivity.hazardSearchMinimumBioactivityByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;MinimumBioactivitySearchResponse, HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdError&gt;</code>, with `result.value` of type <code>[MinimumBioactivitySearchResponse](src/models/minimum-bioactivity-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssayMc

> Source: [HazardAssayMc](src/resources/hazard-assay-mc.ts)

<details>
<summary><code>hazardListMcAllData(request?: HazardAssayMc.HazardListMcAllDataRequest, options?: RequestOptions): ApiPromise&lt;McAllDataListResponse, HazardAssayMc.HazardListMcAllDataError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Mc All Data records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayMc.hazardListMcAllData({ limit: 1000 });
  // TODO: Handle 'response' of type McAllDataListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayMc.HazardListMcAllDataError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayMc.hazardListMcAllData({ limit: 1000 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type McAllDataListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayMc.hazardListMcAllData(request)`

- **OnSuccess**: <code>[McAllDataListResponse](src/models/mc-all-data-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssayMc.HazardListMcAllDataError](src/resources/hazard-assay-mc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayMc.hazardListMcAllData(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;McAllDataListResponse, HazardAssayMc.HazardListMcAllDataError&gt;</code>, with `result.value` of type <code>[McAllDataListResponse](src/models/mc-all-data-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListMcRepresentativeSample(request?: HazardAssayMc.HazardListMcRepresentativeSampleRequest, options?: RequestOptions): ApiPromise&lt;McRepresentativeSampleListResponse, HazardAssayMc.HazardListMcRepresentativeSampleError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Mc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayMc.hazardListMcRepresentativeSample({ limit: 1000 });
  // TODO: Handle 'response' of type McRepresentativeSampleListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayMc.HazardListMcRepresentativeSampleError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayMc.hazardListMcRepresentativeSample({ limit: 1000 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type McRepresentativeSampleListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayMc.hazardListMcRepresentativeSample(request)`

- **OnSuccess**: <code>[McRepresentativeSampleListResponse](src/models/mc-representative-sample-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssayMc.HazardListMcRepresentativeSampleError](src/resources/hazard-assay-mc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayMc.hazardListMcRepresentativeSample(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;McRepresentativeSampleListResponse, HazardAssayMc.HazardListMcRepresentativeSampleError&gt;</code>, with `result.value` of type <code>[McRepresentativeSampleListResponse](src/models/mc-representative-sample-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListMcSummary(request?: HazardAssayMc.HazardListMcSummaryRequest, options?: RequestOptions): ApiPromise&lt;McSummaryProjectionResponse, HazardAssayMc.HazardListMcSummaryError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Without a projection parameter, returns full mc bioactivity summary records ordered by cichem_id and id, using keyset pagination (limit, nextCursor); total is the page size and traversal is not a snapshot. When a projection parameter is supplied, returns all records without pagination using `cipher-mc-sum-med-ac50` (cichem/DTXSID, median AC50, log10 median AC50). page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayMc.hazardListMcSummary({
    projection: McSummaryProjection.CipherMcSumMedAc50,
    limit: 1000,
  });
  // TODO: Handle 'response' of type McSummaryProjectionResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayMc.HazardListMcSummaryError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayMc
  .hazardListMcSummary({ projection: McSummaryProjection.CipherMcSumMedAc50, limit: 1000 })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type McSummaryProjectionResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[McSummaryProjection](src/models/mc-summary-projection.ts)</code> | Response projection. When omitted, the paginated full list is returned. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection is treated as omitted. |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000). Only applies when projection is not supplied.<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page. Only applies when projection is not supplied. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayMc.hazardListMcSummary(request)`

- **OnSuccess**: <code>[McSummaryProjectionResponse](src/models/unions/mc-summary-projection-response.ts)</code>
- **OnError**: throws <code>[HazardAssayMc.HazardListMcSummaryError](src/resources/hazard-assay-mc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayMc.hazardListMcSummary(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;McSummaryProjectionResponse, HazardAssayMc.HazardListMcSummaryError&gt;</code>, with `result.value` of type <code>[McSummaryProjectionResponse](src/models/unions/mc-summary-projection-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListMcSummaryAssayList(request?: HazardAssayMc.HazardListMcSummaryAssayListRequest, options?: RequestOptions): ApiPromise&lt;McSummaryAssayListListResponse, HazardAssayMc.HazardListMcSummaryAssayListError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Mc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayMc.hazardListMcSummaryAssayList({ limit: 1000 });
  // TODO: Handle 'response' of type McSummaryAssayListListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayMc.HazardListMcSummaryAssayListError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayMc.hazardListMcSummaryAssayList({ limit: 1000 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type McSummaryAssayListListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayMc.hazardListMcSummaryAssayList(request)`

- **OnSuccess**: <code>[McSummaryAssayListListResponse](src/models/mc-summary-assay-list-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssayMc.HazardListMcSummaryAssayListError](src/resources/hazard-assay-mc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayMc.hazardListMcSummaryAssayList(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;McSummaryAssayListListResponse, HazardAssayMc.HazardListMcSummaryAssayListError&gt;</code>, with `result.value` of type <code>[McSummaryAssayListListResponse](src/models/mc-summary-assay-list-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchMcAllDataByAeid(request: HazardAssayMc.HazardSearchMcAllDataByAeidRequest, options?: RequestOptions): ApiPromise&lt;McAllDataSearchResponse, HazardAssayMc.HazardSearchMcAllDataByAeidError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc all data records for the given invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayMc.hazardSearchMcAllDataByAeid({ aeid: 1378 });
  // TODO: Handle 'response' of type McAllDataSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayMc.HazardSearchMcAllDataByAeidError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayMc.hazardSearchMcAllDataByAeid({ aeid: 1378 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type McAllDataSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>number</code> | invitrodb assay endpoint id (aeid) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayMc.hazardSearchMcAllDataByAeid(request)`

- **OnSuccess**: <code>[McAllDataSearchResponse](src/models/mc-all-data-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayMc.HazardSearchMcAllDataByAeidError](src/resources/hazard-assay-mc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayMc.hazardSearchMcAllDataByAeid(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;McAllDataSearchResponse, HazardAssayMc.HazardSearchMcAllDataByAeidError&gt;</code>, with `result.value` of type <code>[McAllDataSearchResponse](src/models/mc-all-data-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchMcAllDataByCichemId(request: HazardAssayMc.HazardSearchMcAllDataByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;McAllDataSearchResponse, HazardAssayMc.HazardSearchMcAllDataByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc all data records for the given CIChem checksum chemical identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayMc.hazardSearchMcAllDataByCichemId({
    cichemId: "CICHEM000201822",
  });
  // TODO: Handle 'response' of type McAllDataSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayMc.HazardSearchMcAllDataByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayMc
  .hazardSearchMcAllDataByCichemId({ cichemId: "CICHEM000201822" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type McAllDataSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem checksum chemical identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayMc.hazardSearchMcAllDataByCichemId(request)`

- **OnSuccess**: <code>[McAllDataSearchResponse](src/models/mc-all-data-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayMc.HazardSearchMcAllDataByCichemIdError](src/resources/hazard-assay-mc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayMc.hazardSearchMcAllDataByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;McAllDataSearchResponse, HazardAssayMc.HazardSearchMcAllDataByCichemIdError&gt;</code>, with `result.value` of type <code>[McAllDataSearchResponse](src/models/mc-all-data-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchMcRepresentativeSampleByAeid(request: HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidRequest, options?: RequestOptions): ApiPromise&lt;McRepresentativeSampleSearchResponse, HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc representative sample records for the given invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayMc.hazardSearchMcRepresentativeSampleByAeid({ aeid: 1378 });
  // TODO: Handle 'response' of type McRepresentativeSampleSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayMc
  .hazardSearchMcRepresentativeSampleByAeid({ aeid: 1378 })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type McRepresentativeSampleSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>number</code> | invitrodb assay endpoint id (aeid) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayMc.hazardSearchMcRepresentativeSampleByAeid(request)`

- **OnSuccess**: <code>[McRepresentativeSampleSearchResponse](src/models/mc-representative-sample-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidError](src/resources/hazard-assay-mc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayMc.hazardSearchMcRepresentativeSampleByAeid(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;McRepresentativeSampleSearchResponse, HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidError&gt;</code>, with `result.value` of type <code>[McRepresentativeSampleSearchResponse](src/models/mc-representative-sample-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchMcRepresentativeSampleByCichemId(request: HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;McRepresentativeSampleProjectionResponse, HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc representative sample records for the given CIChem checksum chemical identifier. Supports 'detail' (default, all columns) and 'cipher-mbc-dist-histo' (active-hit AC50 potency, compact) projections.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayMc.hazardSearchMcRepresentativeSampleByCichemId({
    cichemId: "CICHEM000201822",
    projection: McRepresentativeSampleProjection.Detail,
  });
  // TODO: Handle 'response' of type McRepresentativeSampleProjectionResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayMc
  .hazardSearchMcRepresentativeSampleByCichemId({
    cichemId: "CICHEM000201822",
    projection: McRepresentativeSampleProjection.Detail,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type McRepresentativeSampleProjectionResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem checksum chemical identifier |
| <code>projection?</code> | <code>[McRepresentativeSampleProjection](src/models/mc-representative-sample-projection.ts)</code> | Response projection. Allowed values: detail (default, all columns), cipher-mbc-dist-histo (active-hit AC50 potency, compact). The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayMc.hazardSearchMcRepresentativeSampleByCichemId(request)`

- **OnSuccess**: <code>[McRepresentativeSampleProjectionResponse](src/models/unions/mc-representative-sample-projection-response.ts)</code>
- **OnError**: throws <code>[HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdError](src/resources/hazard-assay-mc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayMc.hazardSearchMcRepresentativeSampleByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;McRepresentativeSampleProjectionResponse, HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdError&gt;</code>, with `result.value` of type <code>[McRepresentativeSampleProjectionResponse](src/models/unions/mc-representative-sample-projection-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchMcSummaryAssayListByCichemId(request: HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;McSummaryAssayListSearchResponse, HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact match).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayMc.hazardSearchMcSummaryAssayListByCichemId({
    cichemId: "CICHEM000201822",
  });
  // TODO: Handle 'response' of type McSummaryAssayListSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayMc
  .hazardSearchMcSummaryAssayListByCichemId({ cichemId: "CICHEM000201822" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type McSummaryAssayListSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem checksum chemical identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayMc.hazardSearchMcSummaryAssayListByCichemId(request)`

- **OnSuccess**: <code>[McSummaryAssayListSearchResponse](src/models/mc-summary-assay-list-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdError](src/resources/hazard-assay-mc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayMc.hazardSearchMcSummaryAssayListByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;McSummaryAssayListSearchResponse, HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdError&gt;</code>, with `result.value` of type <code>[McSummaryAssayListSearchResponse](src/models/mc-summary-assay-list-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchMcSummaryAssayListById(request: HazardAssayMc.HazardSearchMcSummaryAssayListByIdRequest, options?: RequestOptions): ApiPromise&lt;McSummaryAssayListSearchResponse, HazardAssayMc.HazardSearchMcSummaryAssayListByIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc bioactivity summary by assay list records for the given invitrodb assay list (collection) id (exact match).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayMc.hazardSearchMcSummaryAssayListById({ assayListId: 158 });
  // TODO: Handle 'response' of type McSummaryAssayListSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayMc.HazardSearchMcSummaryAssayListByIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayMc
  .hazardSearchMcSummaryAssayListById({ assayListId: 158 })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type McSummaryAssayListSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>assayListId</code> | <code>number</code> | invitrodb assay list (collection) id |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayMc.hazardSearchMcSummaryAssayListById(request)`

- **OnSuccess**: <code>[McSummaryAssayListSearchResponse](src/models/mc-summary-assay-list-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayMc.HazardSearchMcSummaryAssayListByIdError](src/resources/hazard-assay-mc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayMc.hazardSearchMcSummaryAssayListById(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;McSummaryAssayListSearchResponse, HazardAssayMc.HazardSearchMcSummaryAssayListByIdError&gt;</code>, with `result.value` of type <code>[McSummaryAssayListSearchResponse](src/models/mc-summary-assay-list-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchMcSummaryAssayListByName(request: HazardAssayMc.HazardSearchMcSummaryAssayListByNameRequest, options?: RequestOptions): ApiPromise&lt;McSummaryAssayListSearchResponse, HazardAssayMc.HazardSearchMcSummaryAssayListByNameError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc bioactivity summary by assay list records whose assay collection (list) name contains the given value, using a case-insensitive partial match (ILIKE).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayMc.hazardSearchMcSummaryAssayListByName({
    assayListName: "Cardiotoxicity",
  });
  // TODO: Handle 'response' of type McSummaryAssayListSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayMc.HazardSearchMcSummaryAssayListByNameError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayMc
  .hazardSearchMcSummaryAssayListByName({ assayListName: "Cardiotoxicity" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type McSummaryAssayListSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>assayListName</code> | <code>string</code> | Assay collection (list) name search term (case-insensitive partial match) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayMc.hazardSearchMcSummaryAssayListByName(request)`

- **OnSuccess**: <code>[McSummaryAssayListSearchResponse](src/models/mc-summary-assay-list-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayMc.HazardSearchMcSummaryAssayListByNameError](src/resources/hazard-assay-mc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayMc.hazardSearchMcSummaryAssayListByName(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;McSummaryAssayListSearchResponse, HazardAssayMc.HazardSearchMcSummaryAssayListByNameError&gt;</code>, with `result.value` of type <code>[McSummaryAssayListSearchResponse](src/models/mc-summary-assay-list-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchMcSummaryByCichemId(request: HazardAssayMc.HazardSearchMcSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;McSummarySearchResponse, HazardAssayMc.HazardSearchMcSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc bioactivity summary records for the given CIChem checksum chemical identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssayMc.hazardSearchMcSummaryByCichemId({
    cichemId: "CICHEM000201822",
  });
  // TODO: Handle 'response' of type McSummarySearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssayMc.HazardSearchMcSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssayMc
  .hazardSearchMcSummaryByCichemId({ cichemId: "CICHEM000201822" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type McSummarySearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem checksum chemical identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssayMc.hazardSearchMcSummaryByCichemId(request)`

- **OnSuccess**: <code>[McSummarySearchResponse](src/models/mc-summary-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssayMc.HazardSearchMcSummaryByCichemIdError](src/resources/hazard-assay-mc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssayMc.hazardSearchMcSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;McSummarySearchResponse, HazardAssayMc.HazardSearchMcSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[McSummarySearchResponse](src/models/mc-summary-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssaySc

> Source: [HazardAssaySc](src/resources/hazard-assay-sc.ts)

<details>
<summary><code>hazardListScAllData(request?: HazardAssaySc.HazardListScAllDataRequest, options?: RequestOptions): ApiPromise&lt;ScAllDataListResponse, HazardAssaySc.HazardListScAllDataError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Sc All Data records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssaySc.hazardListScAllData({ limit: 1000 });
  // TODO: Handle 'response' of type ScAllDataListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssaySc.HazardListScAllDataError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssaySc.hazardListScAllData({ limit: 1000 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ScAllDataListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssaySc.hazardListScAllData(request)`

- **OnSuccess**: <code>[ScAllDataListResponse](src/models/sc-all-data-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssaySc.HazardListScAllDataError](src/resources/hazard-assay-sc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssaySc.hazardListScAllData(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ScAllDataListResponse, HazardAssaySc.HazardListScAllDataError&gt;</code>, with `result.value` of type <code>[ScAllDataListResponse](src/models/sc-all-data-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListScRepresentativeSample(request?: HazardAssaySc.HazardListScRepresentativeSampleRequest, options?: RequestOptions): ApiPromise&lt;ScRepresentativeSampleListResponse, HazardAssaySc.HazardListScRepresentativeSampleError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Sc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssaySc.hazardListScRepresentativeSample({ limit: 1000 });
  // TODO: Handle 'response' of type ScRepresentativeSampleListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssaySc.HazardListScRepresentativeSampleError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssaySc.hazardListScRepresentativeSample({ limit: 1000 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ScRepresentativeSampleListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssaySc.hazardListScRepresentativeSample(request)`

- **OnSuccess**: <code>[ScRepresentativeSampleListResponse](src/models/sc-representative-sample-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssaySc.HazardListScRepresentativeSampleError](src/resources/hazard-assay-sc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssaySc.hazardListScRepresentativeSample(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ScRepresentativeSampleListResponse, HazardAssaySc.HazardListScRepresentativeSampleError&gt;</code>, with `result.value` of type <code>[ScRepresentativeSampleListResponse](src/models/sc-representative-sample-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListScSummary(request?: HazardAssaySc.HazardListScSummaryRequest, options?: RequestOptions): ApiPromise&lt;ScSummaryListResponse, HazardAssaySc.HazardListScSummaryError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Sc Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssaySc.hazardListScSummary({ limit: 1000 });
  // TODO: Handle 'response' of type ScSummaryListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssaySc.HazardListScSummaryError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssaySc.hazardListScSummary({ limit: 1000 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ScSummaryListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssaySc.hazardListScSummary(request)`

- **OnSuccess**: <code>[ScSummaryListResponse](src/models/sc-summary-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssaySc.HazardListScSummaryError](src/resources/hazard-assay-sc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssaySc.hazardListScSummary(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ScSummaryListResponse, HazardAssaySc.HazardListScSummaryError&gt;</code>, with `result.value` of type <code>[ScSummaryListResponse](src/models/sc-summary-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardListScSummaryAssayList(request?: HazardAssaySc.HazardListScSummaryAssayListRequest, options?: RequestOptions): ApiPromise&lt;ScSummaryAssayListListResponse, HazardAssaySc.HazardListScSummaryAssayListError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Sc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssaySc.hazardListScSummaryAssayList({ limit: 1000 });
  // TODO: Handle 'response' of type ScSummaryAssayListListResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssaySc.HazardListScSummaryAssayListError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssaySc.hazardListScSummaryAssayList({ limit: 1000 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ScSummaryAssayListListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssaySc.hazardListScSummaryAssayList(request)`

- **OnSuccess**: <code>[ScSummaryAssayListListResponse](src/models/sc-summary-assay-list-list-response.ts)</code>
- **OnError**: throws <code>[HazardAssaySc.HazardListScSummaryAssayListError](src/resources/hazard-assay-sc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssaySc.hazardListScSummaryAssayList(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ScSummaryAssayListListResponse, HazardAssaySc.HazardListScSummaryAssayListError&gt;</code>, with `result.value` of type <code>[ScSummaryAssayListListResponse](src/models/sc-summary-assay-list-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchScAllDataByAeid(request: HazardAssaySc.HazardSearchScAllDataByAeidRequest, options?: RequestOptions): ApiPromise&lt;ScAllDataSearchResponse, HazardAssaySc.HazardSearchScAllDataByAeidError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc all data records for the given invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssaySc.hazardSearchScAllDataByAeid({ aeid: 69 });
  // TODO: Handle 'response' of type ScAllDataSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssaySc.HazardSearchScAllDataByAeidError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssaySc.hazardSearchScAllDataByAeid({ aeid: 69 }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ScAllDataSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>number</code> | invitrodb assay endpoint id (aeid) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssaySc.hazardSearchScAllDataByAeid(request)`

- **OnSuccess**: <code>[ScAllDataSearchResponse](src/models/sc-all-data-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssaySc.HazardSearchScAllDataByAeidError](src/resources/hazard-assay-sc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssaySc.hazardSearchScAllDataByAeid(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ScAllDataSearchResponse, HazardAssaySc.HazardSearchScAllDataByAeidError&gt;</code>, with `result.value` of type <code>[ScAllDataSearchResponse](src/models/sc-all-data-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchScAllDataByCichemId(request: HazardAssaySc.HazardSearchScAllDataByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ScAllDataSearchResponse, HazardAssaySc.HazardSearchScAllDataByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc all data records for the given CIChem checksum chemical identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssaySc.hazardSearchScAllDataByCichemId({
    cichemId: "CICHEM000201822",
  });
  // TODO: Handle 'response' of type ScAllDataSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssaySc.HazardSearchScAllDataByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssaySc
  .hazardSearchScAllDataByCichemId({ cichemId: "CICHEM000201822" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ScAllDataSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem checksum chemical identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssaySc.hazardSearchScAllDataByCichemId(request)`

- **OnSuccess**: <code>[ScAllDataSearchResponse](src/models/sc-all-data-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssaySc.HazardSearchScAllDataByCichemIdError](src/resources/hazard-assay-sc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssaySc.hazardSearchScAllDataByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ScAllDataSearchResponse, HazardAssaySc.HazardSearchScAllDataByCichemIdError&gt;</code>, with `result.value` of type <code>[ScAllDataSearchResponse](src/models/sc-all-data-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchScRepresentativeSampleByAeid(request: HazardAssaySc.HazardSearchScRepresentativeSampleByAeidRequest, options?: RequestOptions): ApiPromise&lt;ScRepresentativeSampleSearchResponse, HazardAssaySc.HazardSearchScRepresentativeSampleByAeidError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc representative sample records for the given invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssaySc.hazardSearchScRepresentativeSampleByAeid({ aeid: 63 });
  // TODO: Handle 'response' of type ScRepresentativeSampleSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssaySc.HazardSearchScRepresentativeSampleByAeidError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssaySc
  .hazardSearchScRepresentativeSampleByAeid({ aeid: 63 })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ScRepresentativeSampleSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>number</code> | invitrodb assay endpoint id (aeid) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssaySc.hazardSearchScRepresentativeSampleByAeid(request)`

- **OnSuccess**: <code>[ScRepresentativeSampleSearchResponse](src/models/sc-representative-sample-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssaySc.HazardSearchScRepresentativeSampleByAeidError](src/resources/hazard-assay-sc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssaySc.hazardSearchScRepresentativeSampleByAeid(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ScRepresentativeSampleSearchResponse, HazardAssaySc.HazardSearchScRepresentativeSampleByAeidError&gt;</code>, with `result.value` of type <code>[ScRepresentativeSampleSearchResponse](src/models/sc-representative-sample-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchScRepresentativeSampleByCichemId(request: HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ScRepresentativeSampleSearchResponse, HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc representative sample records for the given CIChem checksum chemical identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssaySc.hazardSearchScRepresentativeSampleByCichemId({
    cichemId: "CICHEM000201822",
  });
  // TODO: Handle 'response' of type ScRepresentativeSampleSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssaySc
  .hazardSearchScRepresentativeSampleByCichemId({ cichemId: "CICHEM000201822" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ScRepresentativeSampleSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem checksum chemical identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssaySc.hazardSearchScRepresentativeSampleByCichemId(request)`

- **OnSuccess**: <code>[ScRepresentativeSampleSearchResponse](src/models/sc-representative-sample-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdError](src/resources/hazard-assay-sc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssaySc.hazardSearchScRepresentativeSampleByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ScRepresentativeSampleSearchResponse, HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdError&gt;</code>, with `result.value` of type <code>[ScRepresentativeSampleSearchResponse](src/models/sc-representative-sample-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchScSummaryAssayListByCichemId(request: HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ScSummaryAssayListSearchResponse, HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact match).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssaySc.hazardSearchScSummaryAssayListByCichemId({
    cichemId: "CICHEM000201822",
  });
  // TODO: Handle 'response' of type ScSummaryAssayListSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssaySc
  .hazardSearchScSummaryAssayListByCichemId({ cichemId: "CICHEM000201822" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ScSummaryAssayListSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem checksum chemical identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssaySc.hazardSearchScSummaryAssayListByCichemId(request)`

- **OnSuccess**: <code>[ScSummaryAssayListSearchResponse](src/models/sc-summary-assay-list-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdError](src/resources/hazard-assay-sc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssaySc.hazardSearchScSummaryAssayListByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ScSummaryAssayListSearchResponse, HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdError&gt;</code>, with `result.value` of type <code>[ScSummaryAssayListSearchResponse](src/models/sc-summary-assay-list-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchScSummaryAssayListById(request: HazardAssaySc.HazardSearchScSummaryAssayListByIdRequest, options?: RequestOptions): ApiPromise&lt;ScSummaryAssayListSearchResponse, HazardAssaySc.HazardSearchScSummaryAssayListByIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc bioactivity summary by assay list records for the given invitrodb assay list (collection) id (exact match).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssaySc.hazardSearchScSummaryAssayListById({ assayListId: 151 });
  // TODO: Handle 'response' of type ScSummaryAssayListSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssaySc.HazardSearchScSummaryAssayListByIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssaySc
  .hazardSearchScSummaryAssayListById({ assayListId: 151 })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ScSummaryAssayListSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>assayListId</code> | <code>number</code> | invitrodb assay list (collection) id |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssaySc.hazardSearchScSummaryAssayListById(request)`

- **OnSuccess**: <code>[ScSummaryAssayListSearchResponse](src/models/sc-summary-assay-list-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssaySc.HazardSearchScSummaryAssayListByIdError](src/resources/hazard-assay-sc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssaySc.hazardSearchScSummaryAssayListById(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ScSummaryAssayListSearchResponse, HazardAssaySc.HazardSearchScSummaryAssayListByIdError&gt;</code>, with `result.value` of type <code>[ScSummaryAssayListSearchResponse](src/models/sc-summary-assay-list-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchScSummaryAssayListByName(request: HazardAssaySc.HazardSearchScSummaryAssayListByNameRequest, options?: RequestOptions): ApiPromise&lt;ScSummaryAssayListSearchResponse, HazardAssaySc.HazardSearchScSummaryAssayListByNameError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc bioactivity summary by assay list records whose assay collection (list) name contains the given value, using a case-insensitive partial match (ILIKE).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssaySc.hazardSearchScSummaryAssayListByName({
    assayListName: "ToxCast ER",
  });
  // TODO: Handle 'response' of type ScSummaryAssayListSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssaySc.HazardSearchScSummaryAssayListByNameError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssaySc
  .hazardSearchScSummaryAssayListByName({ assayListName: "ToxCast ER" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ScSummaryAssayListSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>assayListName</code> | <code>string</code> | Assay collection (list) name search term (case-insensitive partial match) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssaySc.hazardSearchScSummaryAssayListByName(request)`

- **OnSuccess**: <code>[ScSummaryAssayListSearchResponse](src/models/sc-summary-assay-list-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssaySc.HazardSearchScSummaryAssayListByNameError](src/resources/hazard-assay-sc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssaySc.hazardSearchScSummaryAssayListByName(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ScSummaryAssayListSearchResponse, HazardAssaySc.HazardSearchScSummaryAssayListByNameError&gt;</code>, with `result.value` of type <code>[ScSummaryAssayListSearchResponse](src/models/sc-summary-assay-list-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>hazardSearchScSummaryByCichemId(request: HazardAssaySc.HazardSearchScSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ScSummarySearchResponse, HazardAssaySc.HazardSearchScSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc bioactivity summary records for the given CIChem checksum chemical identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.hazardAssaySc.hazardSearchScSummaryByCichemId({
    cichemId: "CICHEM000201822",
  });
  // TODO: Handle 'response' of type ScSummarySearchResponse
} catch (err) {
  // TODO: Handle 'err' of type HazardAssaySc.HazardSearchScSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.hazardAssaySc
  .hazardSearchScSummaryByCichemId({ cichemId: "CICHEM000201822" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ScSummarySearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CIChem checksum chemical identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.hazardAssaySc.hazardSearchScSummaryByCichemId(request)`

- **OnSuccess**: <code>[ScSummarySearchResponse](src/models/sc-summary-search-response.ts)</code>
- **OnError**: throws <code>[HazardAssaySc.HazardSearchScSummaryByCichemIdError](src/resources/hazard-assay-sc.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.hazardAssaySc.hazardSearchScSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ScSummarySearchResponse, HazardAssaySc.HazardSearchScSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[ScSummarySearchResponse](src/models/sc-summary-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureCache

> Source: [ExposureCache](src/resources/exposure-cache.ts)

<details>
<summary><code>getExposureCacheStatuses(options?: RequestOptions): ApiPromise&lt;CacheStatusResponse[], ExposureCache.GetExposureCacheStatusesError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns the list of exposure cache names, statuses, and last successful refresh timestamps.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCache.getExposureCacheStatuses();
  // TODO: Handle 'response' of type CacheStatusResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureCache.GetExposureCacheStatusesError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCache.getExposureCacheStatuses().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CacheStatusResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCache.getExposureCacheStatuses()`

- **OnSuccess**: <code>[CacheStatusResponse](src/models/cache-status-response.ts)[]</code>
- **OnError**: throws <code>[ExposureCache.GetExposureCacheStatusesError](src/resources/exposure-cache.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCache.getExposureCacheStatuses().asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CacheStatusResponse[], ExposureCache.GetExposureCacheStatusesError&gt;</code>, with `result.value` of type <code>[CacheStatusResponse](src/models/cache-status-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>getExposureCardSnapshot(options?: RequestOptions): ApiPromise&lt;ExposureCardResponse[], ExposureCache.GetExposureCardSnapshotError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns the current exposure card cache snapshot with per-source cichemCount and global totalCount values. During refresh the endpoint returns an empty array.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCache.getExposureCardSnapshot();
  // TODO: Handle 'response' of type ExposureCardResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureCache.GetExposureCardSnapshotError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCache.getExposureCardSnapshot().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ExposureCardResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCache.getExposureCardSnapshot()`

- **OnSuccess**: <code>[ExposureCardResponse](src/models/exposure-card-response.ts)[]</code>
- **OnError**: throws <code>[ExposureCache.GetExposureCardSnapshotError](src/resources/exposure-cache.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCache.getExposureCardSnapshot().asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ExposureCardResponse[], ExposureCache.GetExposureCardSnapshotError&gt;</code>, with `result.value` of type <code>[ExposureCardResponse](src/models/exposure-card-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureEmission

> Source: [ExposureEmission](src/resources/exposure-emission.ts)

<details>
<summary><code>exposureBatchSearchEmissionByCichemId(request: ExposureEmission.ExposureBatchSearchEmissionByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;EmissionProjectionResponse[], ExposureEmission.ExposureBatchSearchEmissionByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns emission records for multiple chemical IDs. Supports projection selection through the projection query parameter (default detail).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureEmission.exposureBatchSearchEmissionByCichemId({
    projection: EmissionProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type EmissionProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureEmission.ExposureBatchSearchEmissionByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureEmission
  .exposureBatchSearchEmissionByCichemId({
    projection: EmissionProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type EmissionProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[EmissionProjection](src/models/emission-projection.ts)</code> | Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted. |
| <code>body</code> | <code>[EmissionCichemIdBatchRequest](src/models/emission-cichem-id-batch-request.ts)</code> | Batch request with chemical IDs |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureEmission.exposureBatchSearchEmissionByCichemId(request)`

- **OnSuccess**: <code>[EmissionProjectionResponse](src/models/unions/emission-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureEmission.ExposureBatchSearchEmissionByCichemIdError](src/resources/exposure-emission.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureEmission.exposureBatchSearchEmissionByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;EmissionProjectionResponse[], ExposureEmission.ExposureBatchSearchEmissionByCichemIdError&gt;</code>, with `result.value` of type <code>[EmissionProjectionResponse](src/models/unions/emission-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureBatchSearchPredictedEmissionByCichemId(request: ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;PredictedEmissionProjectionResponse[], ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns predicted emission records for multiple chemical IDs. Supports projection selection through the projection query parameter (default detail).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureEmission.exposureBatchSearchPredictedEmissionByCichemId({
    projection: EmissionProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type PredictedEmissionProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureEmission
  .exposureBatchSearchPredictedEmissionByCichemId({
    projection: EmissionProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type PredictedEmissionProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[EmissionProjection](src/models/emission-projection.ts)</code> | Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted. |
| <code>body</code> | <code>[EmissionCichemIdBatchRequest](src/models/emission-cichem-id-batch-request.ts)</code> | Batch request with chemical IDs |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureEmission.exposureBatchSearchPredictedEmissionByCichemId(request)`

- **OnSuccess**: <code>[PredictedEmissionProjectionResponse](src/models/unions/predicted-emission-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdError](src/resources/exposure-emission.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureEmission.exposureBatchSearchPredictedEmissionByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;PredictedEmissionProjectionResponse[], ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdError&gt;</code>, with `result.value` of type <code>[PredictedEmissionProjectionResponse](src/models/unions/predicted-emission-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureBatchSearchProductionUseByCichemId(request: ExposureEmission.ExposureBatchSearchProductionUseByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ProductionUseProjectionResponse[], ExposureEmission.ExposureBatchSearchProductionUseByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns production and use volume records for multiple chemical IDs. Supports projection selection through the projection query parameter (default detail).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureEmission.exposureBatchSearchProductionUseByCichemId({
    projection: ProductionUseProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type ProductionUseProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureEmission.ExposureBatchSearchProductionUseByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureEmission
  .exposureBatchSearchProductionUseByCichemId({
    projection: ProductionUseProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ProductionUseProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[ProductionUseProjection](src/models/production-use-projection.ts)</code> | Case-insensitive response projection. Values: detail (default), cipher-emission-summary, cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted. |
| <code>body</code> | <code>[EmissionCichemIdBatchRequest](src/models/emission-cichem-id-batch-request.ts)</code> | Batch request with chemical IDs |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureEmission.exposureBatchSearchProductionUseByCichemId(request)`

- **OnSuccess**: <code>[ProductionUseProjectionResponse](src/models/unions/production-use-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureEmission.ExposureBatchSearchProductionUseByCichemIdError](src/resources/exposure-emission.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureEmission.exposureBatchSearchProductionUseByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ProductionUseProjectionResponse[], ExposureEmission.ExposureBatchSearchProductionUseByCichemIdError&gt;</code>, with `result.value` of type <code>[ProductionUseProjectionResponse](src/models/unions/production-use-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListEmission(request?: ExposureEmission.ExposureListEmissionRequest, options?: RequestOptions): ApiPromise&lt;EmissionListResponse, ExposureEmission.ExposureListEmissionError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full emission records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureEmission.exposureListEmission();
  // TODO: Handle 'response' of type EmissionListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureEmission.ExposureListEmissionError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureEmission.exposureListEmission().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type EmissionListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureEmission.exposureListEmission(request)`

- **OnSuccess**: <code>[EmissionListResponse](src/models/emission-list-response.ts)</code>
- **OnError**: throws <code>[ExposureEmission.ExposureListEmissionError](src/resources/exposure-emission.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureEmission.exposureListEmission(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;EmissionListResponse, ExposureEmission.ExposureListEmissionError&gt;</code>, with `result.value` of type <code>[EmissionListResponse](src/models/emission-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListPredictedEmission(request?: ExposureEmission.ExposureListPredictedEmissionRequest, options?: RequestOptions): ApiPromise&lt;PredictedEmissionListResponse, ExposureEmission.ExposureListPredictedEmissionError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full predicted emission records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureEmission.exposureListPredictedEmission();
  // TODO: Handle 'response' of type PredictedEmissionListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureEmission.ExposureListPredictedEmissionError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureEmission.exposureListPredictedEmission().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type PredictedEmissionListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureEmission.exposureListPredictedEmission(request)`

- **OnSuccess**: <code>[PredictedEmissionListResponse](src/models/predicted-emission-list-response.ts)</code>
- **OnError**: throws <code>[ExposureEmission.ExposureListPredictedEmissionError](src/resources/exposure-emission.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureEmission.exposureListPredictedEmission(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;PredictedEmissionListResponse, ExposureEmission.ExposureListPredictedEmissionError&gt;</code>, with `result.value` of type <code>[PredictedEmissionListResponse](src/models/predicted-emission-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListProductionUse(request?: ExposureEmission.ExposureListProductionUseRequest, options?: RequestOptions): ApiPromise&lt;ProductionUseListResponse, ExposureEmission.ExposureListProductionUseError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full production use records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureEmission.exposureListProductionUse();
  // TODO: Handle 'response' of type ProductionUseListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureEmission.ExposureListProductionUseError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureEmission.exposureListProductionUse().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ProductionUseListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureEmission.exposureListProductionUse(request)`

- **OnSuccess**: <code>[ProductionUseListResponse](src/models/production-use-list-response.ts)</code>
- **OnError**: throws <code>[ExposureEmission.ExposureListProductionUseError](src/resources/exposure-emission.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureEmission.exposureListProductionUse(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ProductionUseListResponse, ExposureEmission.ExposureListProductionUseError&gt;</code>, with `result.value` of type <code>[ProductionUseListResponse](src/models/production-use-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchEmissionByCichemId(request: ExposureEmission.ExposureSearchEmissionByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;EmissionProjectionResponse[], ExposureEmission.ExposureSearchEmissionByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns emission records for the given chemical ID. Supports optional projection parameter to control response detail level (default detail).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureEmission.exposureSearchEmissionByCichemId({
    cichemId: "DTXCID...",
    projection: EmissionProjection.Detail,
  });
  // TODO: Handle 'response' of type EmissionProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureEmission.ExposureSearchEmissionByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureEmission
  .exposureSearchEmissionByCichemId({ cichemId: "DTXCID...", projection: EmissionProjection.Detail })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type EmissionProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical identifier |
| <code>projection?</code> | <code>[EmissionProjection](src/models/emission-projection.ts)</code> | Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureEmission.exposureSearchEmissionByCichemId(request)`

- **OnSuccess**: <code>[EmissionProjectionResponse](src/models/unions/emission-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureEmission.ExposureSearchEmissionByCichemIdError](src/resources/exposure-emission.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureEmission.exposureSearchEmissionByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;EmissionProjectionResponse[], ExposureEmission.ExposureSearchEmissionByCichemIdError&gt;</code>, with `result.value` of type <code>[EmissionProjectionResponse](src/models/unions/emission-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchPredictedEmissionByCichemId(request: ExposureEmission.ExposureSearchPredictedEmissionByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;EmissionProjectionResponse[], ExposureEmission.ExposureSearchPredictedEmissionByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns predicted emission records for the given chemical ID. Supports optional projection parameter to control response detail level.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureEmission.exposureSearchPredictedEmissionByCichemId({
    cichemId: "DTXCID...",
    projection: EmissionProjection.Detail,
  });
  // TODO: Handle 'response' of type EmissionProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureEmission.ExposureSearchPredictedEmissionByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureEmission
  .exposureSearchPredictedEmissionByCichemId({ cichemId: "DTXCID...", projection: EmissionProjection.Detail })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type EmissionProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical identifier |
| <code>projection?</code> | <code>[EmissionProjection](src/models/emission-projection.ts)</code> | Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureEmission.exposureSearchPredictedEmissionByCichemId(request)`

- **OnSuccess**: <code>[EmissionProjectionResponse](src/models/unions/emission-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureEmission.ExposureSearchPredictedEmissionByCichemIdError](src/resources/exposure-emission.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureEmission.exposureSearchPredictedEmissionByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;EmissionProjectionResponse[], ExposureEmission.ExposureSearchPredictedEmissionByCichemIdError&gt;</code>, with `result.value` of type <code>[EmissionProjectionResponse](src/models/unions/emission-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchProductionUseByCichemId(request: ExposureEmission.ExposureSearchProductionUseByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ProductionUseProjectionResponse[], ExposureEmission.ExposureSearchProductionUseByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns production and use volume records for the given chemical ID. Supports optional projection parameter to control response detail level.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureEmission.exposureSearchProductionUseByCichemId({
    cichemId: "DTXCID...",
    projection: ProductionUseProjection.Detail,
  });
  // TODO: Handle 'response' of type ProductionUseProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureEmission.ExposureSearchProductionUseByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureEmission
  .exposureSearchProductionUseByCichemId({
    cichemId: "DTXCID...",
    projection: ProductionUseProjection.Detail,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ProductionUseProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical identifier |
| <code>projection?</code> | <code>[ProductionUseProjection](src/models/production-use-projection.ts)</code> | Case-insensitive response projection. Values: detail (default), cipher-emission-summary, cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureEmission.exposureSearchProductionUseByCichemId(request)`

- **OnSuccess**: <code>[ProductionUseProjectionResponse](src/models/unions/production-use-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureEmission.ExposureSearchProductionUseByCichemIdError](src/resources/exposure-emission.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureEmission.exposureSearchProductionUseByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ProductionUseProjectionResponse[], ExposureEmission.ExposureSearchProductionUseByCichemIdError&gt;</code>, with `result.value` of type <code>[ProductionUseProjectionResponse](src/models/unions/production-use-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureIntake

> Source: [ExposureIntake](src/resources/exposure-intake.ts)

<details>
<summary><code>exposureBatchSearchIntakeInferenceByCichemId(request: ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;IntakeInferenceFullResponse[], ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns exposure inference records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIntake.exposureBatchSearchIntakeInferenceByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type IntakeInferenceFullResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIntake
  .exposureBatchSearchIntakeInferenceByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IntakeInferenceFullResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[IntakeInferenceBatchRequest](src/models/intake-inference-batch-request.ts)</code> | Batch lookup request body containing one or more CiChem IDs |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIntake.exposureBatchSearchIntakeInferenceByCichemId(request)`

- **OnSuccess**: <code>[IntakeInferenceFullResponse](src/models/intake-inference-full-response.ts)[]</code>
- **OnError**: throws <code>[ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdError](src/resources/exposure-intake.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIntake.exposureBatchSearchIntakeInferenceByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IntakeInferenceFullResponse[], ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdError&gt;</code>, with `result.value` of type <code>[IntakeInferenceFullResponse](src/models/intake-inference-full-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureBatchSearchIntakePathwayByCichemId(request: ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;IntakePathwayFullSearchResponse, ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns exposure pathway records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIntake.exposureBatchSearchIntakePathwayByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type IntakePathwayFullSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIntake
  .exposureBatchSearchIntakePathwayByCichemId({ body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] } })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IntakePathwayFullSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[IntakePathwayBatchRequest](src/models/intake-pathway-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIntake.exposureBatchSearchIntakePathwayByCichemId(request)`

- **OnSuccess**: <code>[IntakePathwayFullSearchResponse](src/models/intake-pathway-full-search-response.ts)</code>
- **OnError**: throws <code>[ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdError](src/resources/exposure-intake.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIntake.exposureBatchSearchIntakePathwayByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IntakePathwayFullSearchResponse, ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdError&gt;</code>, with `result.value` of type <code>[IntakePathwayFullSearchResponse](src/models/intake-pathway-full-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureBatchSearchIntakePredictionByCichemId(request: ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;IntakePredictionLookupProjectionResponse[], ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns exposure prediction records for a batch of Chemical Insights Chemical Identifiers. Supports the detail (default) and seem3-consensus-path-tiles projections.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIntake.exposureBatchSearchIntakePredictionByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type IntakePredictionLookupProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIntake
  .exposureBatchSearchIntakePredictionByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IntakePredictionLookupProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[IntakePredictionLookupProjection](src/models/intake-prediction-lookup-projection.ts)</code> | Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary, probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd for every requested CiChem ID. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A whitespace-only projection defaults to detail. |
| <code>body</code> | <code>[IntakePredictionBatchRequest](src/models/intake-prediction-batch-request.ts)</code> | Batch lookup request body containing one or more CiChem IDs |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIntake.exposureBatchSearchIntakePredictionByCichemId(request)`

- **OnSuccess**: <code>[IntakePredictionLookupProjectionResponse](src/models/unions/intake-prediction-lookup-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdError](src/resources/exposure-intake.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIntake.exposureBatchSearchIntakePredictionByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IntakePredictionLookupProjectionResponse[], ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdError&gt;</code>, with `result.value` of type <code>[IntakePredictionLookupProjectionResponse](src/models/unions/intake-prediction-lookup-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListIntakeInference(request?: ExposureIntake.ExposureListIntakeInferenceRequest, options?: RequestOptions): ApiPromise&lt;IntakeInferenceListResponse, ExposureIntake.ExposureListIntakeInferenceError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIntake.exposureListIntakeInference();
  // TODO: Handle 'response' of type IntakeInferenceListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureIntake.ExposureListIntakeInferenceError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIntake.exposureListIntakeInference().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IntakeInferenceListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1-10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIntake.exposureListIntakeInference(request)`

- **OnSuccess**: <code>[IntakeInferenceListResponse](src/models/intake-inference-list-response.ts)</code>
- **OnError**: throws <code>[ExposureIntake.ExposureListIntakeInferenceError](src/resources/exposure-intake.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIntake.exposureListIntakeInference(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IntakeInferenceListResponse, ExposureIntake.ExposureListIntakeInferenceError&gt;</code>, with `result.value` of type <code>[IntakeInferenceListResponse](src/models/intake-inference-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListIntakePathway(request?: ExposureIntake.ExposureListIntakePathwayRequest, options?: RequestOptions): ApiPromise&lt;IntakePathwayListResponse, ExposureIntake.ExposureListIntakePathwayError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIntake.exposureListIntakePathway();
  // TODO: Handle 'response' of type IntakePathwayListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureIntake.ExposureListIntakePathwayError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIntake.exposureListIntakePathway().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IntakePathwayListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1-10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIntake.exposureListIntakePathway(request)`

- **OnSuccess**: <code>[IntakePathwayListResponse](src/models/intake-pathway-list-response.ts)</code>
- **OnError**: throws <code>[ExposureIntake.ExposureListIntakePathwayError](src/resources/exposure-intake.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIntake.exposureListIntakePathway(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IntakePathwayListResponse, ExposureIntake.ExposureListIntakePathwayError&gt;</code>, with `result.value` of type <code>[IntakePathwayListResponse](src/models/intake-pathway-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListIntakePrediction(request?: ExposureIntake.ExposureListIntakePredictionRequest, options?: RequestOptions): ApiPromise&lt;ExposureIntakePredictionsResponse, ExposureIntake.ExposureListIntakePredictionError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Without a projection, returns full exposure prediction records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported. The seem3-consensus-histo projection returns all SEEM3-Consensus rows as a plain array, preserving duplicates and nulls without guaranteed ordering; limit and nextCursor are ignored.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIntake.exposureListIntakePrediction({
    projection: IntakePredictionListProjection.Seem3ConsensusHisto,
  });
  // TODO: Handle 'response' of type ExposureIntakePredictionsResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureIntake.ExposureListIntakePredictionError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIntake
  .exposureListIntakePrediction({ projection: IntakePredictionListProjection.Seem3ConsensusHisto })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ExposureIntakePredictionsResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[IntakePredictionListProjection](src/models/intake-prediction-list-projection.ts)</code> | Optional response projection. Allowed value: seem3-consensus-histo; Uppercase enum names such as SEEM3_CONSENSUS_HISTO are also accepted. Omit for the paginated full list. |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1-10000; default 1000). Ignored for seem3-consensus-histo.<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page. Ignored for seem3-consensus-histo. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIntake.exposureListIntakePrediction(request)`

- **OnSuccess**: <code>[ExposureIntakePredictionsResponse](src/models/unions/exposure-intake-predictions-response.ts)</code>
- **OnError**: throws <code>[ExposureIntake.ExposureListIntakePredictionError](src/resources/exposure-intake.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIntake.exposureListIntakePrediction(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ExposureIntakePredictionsResponse, ExposureIntake.ExposureListIntakePredictionError&gt;</code>, with `result.value` of type <code>[ExposureIntakePredictionsResponse](src/models/unions/exposure-intake-predictions-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListIntakeSummary(request?: ExposureIntake.ExposureListIntakeSummaryRequest, options?: RequestOptions): ApiPromise&lt;IntakeSummaryListResponse, ExposureIntake.ExposureListIntakeSummaryError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns exposure-intake summary rows (SEEM3-Consensus predictions for the Total demographic joined with Total inferences) using keyset pagination ordered by cichem_id and prediction id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIntake.exposureListIntakeSummary();
  // TODO: Handle 'response' of type IntakeSummaryListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureIntake.ExposureListIntakeSummaryError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIntake.exposureListIntakeSummary().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IntakeSummaryListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1-10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIntake.exposureListIntakeSummary(request)`

- **OnSuccess**: <code>[IntakeSummaryListResponse](src/models/intake-summary-list-response.ts)</code>
- **OnError**: throws <code>[ExposureIntake.ExposureListIntakeSummaryError](src/resources/exposure-intake.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIntake.exposureListIntakeSummary(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IntakeSummaryListResponse, ExposureIntake.ExposureListIntakeSummaryError&gt;</code>, with `result.value` of type <code>[IntakeSummaryListResponse](src/models/intake-summary-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchIntakeInferenceByCichemId(request: ExposureIntake.ExposureSearchIntakeInferenceByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;IntakeInferenceFullResponse[], ExposureIntake.ExposureSearchIntakeInferenceByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns exposure inference records for a given Chemical Insights Chemical Identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIntake.exposureSearchIntakeInferenceByCichemId({
    cichemId: "CICHEM000204420",
  });
  // TODO: Handle 'response' of type IntakeInferenceFullResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureIntake.ExposureSearchIntakeInferenceByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIntake
  .exposureSearchIntakeInferenceByCichemId({ cichemId: "CICHEM000204420" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IntakeInferenceFullResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Chemical Identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIntake.exposureSearchIntakeInferenceByCichemId(request)`

- **OnSuccess**: <code>[IntakeInferenceFullResponse](src/models/intake-inference-full-response.ts)[]</code>
- **OnError**: throws <code>[ExposureIntake.ExposureSearchIntakeInferenceByCichemIdError](src/resources/exposure-intake.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIntake.exposureSearchIntakeInferenceByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IntakeInferenceFullResponse[], ExposureIntake.ExposureSearchIntakeInferenceByCichemIdError&gt;</code>, with `result.value` of type <code>[IntakeInferenceFullResponse](src/models/intake-inference-full-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchIntakePathwayByCichemId(request: ExposureIntake.ExposureSearchIntakePathwayByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;IntakePathwayFullSearchResponse, ExposureIntake.ExposureSearchIntakePathwayByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns predicted exposure pathway probabilities for a given Chemical Insights Chemical Identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIntake.exposureSearchIntakePathwayByCichemId({
    cichemId: "CICHEM-001",
  });
  // TODO: Handle 'response' of type IntakePathwayFullSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureIntake.ExposureSearchIntakePathwayByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIntake
  .exposureSearchIntakePathwayByCichemId({ cichemId: "CICHEM-001" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IntakePathwayFullSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Chemical Identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIntake.exposureSearchIntakePathwayByCichemId(request)`

- **OnSuccess**: <code>[IntakePathwayFullSearchResponse](src/models/intake-pathway-full-search-response.ts)</code>
- **OnError**: throws <code>[ExposureIntake.ExposureSearchIntakePathwayByCichemIdError](src/resources/exposure-intake.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIntake.exposureSearchIntakePathwayByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IntakePathwayFullSearchResponse, ExposureIntake.ExposureSearchIntakePathwayByCichemIdError&gt;</code>, with `result.value` of type <code>[IntakePathwayFullSearchResponse](src/models/intake-pathway-full-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchIntakePredictionByCichemId(request: ExposureIntake.ExposureSearchIntakePredictionByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;IntakePredictionLookupProjectionResponse[], ExposureIntake.ExposureSearchIntakePredictionByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns exposure prediction records for a given Chemical Insights Chemical Identifier. The seem3-consensus-path-tiles projection returns predicted exposure pathway probabilities from the SEEM framework, rounded to two decimal places, left-joined with SEEM3-Consensus predictions for inSeemAd. Pathways without a consensus prediction retain a null inSeemAd. Multiple consensus matches produce multiple rows; ordering is unspecified.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIntake.exposureSearchIntakePredictionByCichemId({
    cichemId: "CICHEM003268935",
    projection: IntakePredictionLookupProjection.Seem3ConsensusPathTiles,
  });
  // TODO: Handle 'response' of type IntakePredictionLookupProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureIntake.ExposureSearchIntakePredictionByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIntake
  .exposureSearchIntakePredictionByCichemId({
    cichemId: "CICHEM003268935",
    projection: IntakePredictionLookupProjection.Seem3ConsensusPathTiles,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IntakePredictionLookupProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Chemical Identifier |
| <code>projection?</code> | <code>[IntakePredictionLookupProjection](src/models/intake-prediction-lookup-projection.ts)</code> | Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary, probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd as a plain array; returns [] if no pathways exist. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A whitespace-only projection defaults to detail. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIntake.exposureSearchIntakePredictionByCichemId(request)`

- **OnSuccess**: <code>[IntakePredictionLookupProjectionResponse](src/models/unions/intake-prediction-lookup-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureIntake.ExposureSearchIntakePredictionByCichemIdError](src/resources/exposure-intake.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIntake.exposureSearchIntakePredictionByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IntakePredictionLookupProjectionResponse[], ExposureIntake.ExposureSearchIntakePredictionByCichemIdError&gt;</code>, with `result.value` of type <code>[IntakePredictionLookupProjectionResponse](src/models/unions/intake-prediction-lookup-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchIntakeSummaryByCichemId(request: ExposureIntake.ExposureSearchIntakeSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;IntakeSummaryResponse[], ExposureIntake.ExposureSearchIntakeSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns exposure-intake data for a given Chemical Insights Registry of Chemicals Identifier.
The data combines exposure predictions with exposure inferences for the Total demographic
using the SEEM3-Consensus method.

The response includes:
- Percentile and rank values from both inference and prediction data
- 50th percentile (p50) exposure values from both sources
- Chemical identifier, method, and demographic information

Returns an empty list if no data is found for the given CIChem ID.


</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIntake.exposureSearchIntakeSummaryByCichemId({
    cichemId: "CICHEM000225292",
  });
  // TODO: Handle 'response' of type IntakeSummaryResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureIntake.ExposureSearchIntakeSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIntake
  .exposureSearchIntakeSummaryByCichemId({ cichemId: "CICHEM000225292" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IntakeSummaryResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Registry of Chemicals Identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIntake.exposureSearchIntakeSummaryByCichemId(request)`

- **OnSuccess**: <code>[IntakeSummaryResponse](src/models/intake-summary-response.ts)[]</code>
- **OnError**: throws <code>[ExposureIntake.ExposureSearchIntakeSummaryByCichemIdError](src/resources/exposure-intake.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIntake.exposureSearchIntakeSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IntakeSummaryResponse[], ExposureIntake.ExposureSearchIntakeSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[IntakeSummaryResponse](src/models/intake-summary-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureIvive

> Source: [ExposureIvive](src/resources/exposure-ivive.ts)

<details>
<summary><code>exposureBatchSearchIviveByCichemId(request: ExposureIvive.ExposureBatchSearchIviveByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;IviveFullResponse[], ExposureIvive.ExposureBatchSearchIviveByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns IVIVE factors predicted with HTTK for multiple Chemical Insights identifiers. These factors convert in vitro bioactive concentrations into administered equivalent doses.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIvive.exposureBatchSearchIviveByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type IviveFullResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureIvive.ExposureBatchSearchIviveByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIvive
  .exposureBatchSearchIviveByCichemId({ body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] } })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IviveFullResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[IviveBatchRequest](src/models/ivive-batch-request.ts)</code> | Batch search request with CiChem IDs |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIvive.exposureBatchSearchIviveByCichemId(request)`

- **OnSuccess**: <code>[IviveFullResponse](src/models/ivive-full-response.ts)[]</code>
- **OnError**: throws <code>[ExposureIvive.ExposureBatchSearchIviveByCichemIdError](src/resources/exposure-ivive.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIvive.exposureBatchSearchIviveByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IviveFullResponse[], ExposureIvive.ExposureBatchSearchIviveByCichemIdError&gt;</code>, with `result.value` of type <code>[IviveFullResponse](src/models/ivive-full-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureBatchSearchIviveChemicalByCichemId(request: ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;IviveChemicalProjectionResponse[], ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns physico-chemical property records matching the provided Chemical Insights identifiers. Supports detail (default) and cipher-ivive-chemicals projections, selected by the projection query parameter. The cipher-ivive-chemicals projection uses property-specific ordering. This dataset is intended to be replaced with the ROCprop API.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIvive.exposureBatchSearchIviveChemicalByCichemId({
    projection: IviveChemicalProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type IviveChemicalProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIvive
  .exposureBatchSearchIviveChemicalByCichemId({
    projection: IviveChemicalProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IviveChemicalProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[IviveChemicalProjection](src/models/ivive-chemical-projection.ts)</code> | Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with display-formatted values). Case-insensitive. Default: detail. |
| <code>body</code> | <code>[IviveChemicalBatchRequest](src/models/ivive-chemical-batch-request.ts)</code> | Batch search request with cichem_id values. The cipher-ivive-chemicals projection uses property-specific ordering. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIvive.exposureBatchSearchIviveChemicalByCichemId(request)`

- **OnSuccess**: <code>[IviveChemicalProjectionResponse](src/models/unions/ivive-chemical-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdError](src/resources/exposure-ivive.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIvive.exposureBatchSearchIviveChemicalByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IviveChemicalProjectionResponse[], ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdError&gt;</code>, with `result.value` of type <code>[IviveChemicalProjectionResponse](src/models/unions/ivive-chemical-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListIvive(request?: ExposureIvive.ExposureListIviveRequest, options?: RequestOptions): ApiPromise&lt;IviveListResponse, ExposureIvive.ExposureListIviveError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full IVIVE records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIvive.exposureListIvive();
  // TODO: Handle 'response' of type IviveListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureIvive.ExposureListIviveError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIvive.exposureListIvive().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IviveListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIvive.exposureListIvive(request)`

- **OnSuccess**: <code>[IviveListResponse](src/models/ivive-list-response.ts)</code>
- **OnError**: throws <code>[ExposureIvive.ExposureListIviveError](src/resources/exposure-ivive.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIvive.exposureListIvive(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IviveListResponse, ExposureIvive.ExposureListIviveError&gt;</code>, with `result.value` of type <code>[IviveListResponse](src/models/ivive-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListIviveChemical(request?: ExposureIvive.ExposureListIviveChemicalRequest, options?: RequestOptions): ApiPromise&lt;IviveChemicalListResponse, ExposureIvive.ExposureListIviveChemicalError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full IVIVE chemical property records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIvive.exposureListIviveChemical();
  // TODO: Handle 'response' of type IviveChemicalListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureIvive.ExposureListIviveChemicalError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIvive.exposureListIviveChemical().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IviveChemicalListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIvive.exposureListIviveChemical(request)`

- **OnSuccess**: <code>[IviveChemicalListResponse](src/models/ivive-chemical-list-response.ts)</code>
- **OnError**: throws <code>[ExposureIvive.ExposureListIviveChemicalError](src/resources/exposure-ivive.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIvive.exposureListIviveChemical(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IviveChemicalListResponse, ExposureIvive.ExposureListIviveChemicalError&gt;</code>, with `result.value` of type <code>[IviveChemicalListResponse](src/models/ivive-chemical-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchIviveByCichemId(request: ExposureIvive.ExposureSearchIviveByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;IviveFullResponse[], ExposureIvive.ExposureSearchIviveByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns IVIVE factors predicted with HTTK for a specific Chemical Insights identifier. These factors convert in vitro bioactive concentrations into administered equivalent doses. 

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIvive.exposureSearchIviveByCichemId({ cichemId: "CICHEM000255695" });
  // TODO: Handle 'response' of type IviveFullResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureIvive.ExposureSearchIviveByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIvive
  .exposureSearchIviveByCichemId({ cichemId: "CICHEM000255695" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IviveFullResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Internal chemical identifier used by Chemical Insights. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIvive.exposureSearchIviveByCichemId(request)`

- **OnSuccess**: <code>[IviveFullResponse](src/models/ivive-full-response.ts)[]</code>
- **OnError**: throws <code>[ExposureIvive.ExposureSearchIviveByCichemIdError](src/resources/exposure-ivive.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIvive.exposureSearchIviveByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IviveFullResponse[], ExposureIvive.ExposureSearchIviveByCichemIdError&gt;</code>, with `result.value` of type <code>[IviveFullResponse](src/models/ivive-full-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchIviveChemicalByCichemId(request: ExposureIvive.ExposureSearchIviveChemicalByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;IviveChemicalProjectionResponse[], ExposureIvive.ExposureSearchIviveChemicalByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns physico-chemical property records matching the specified Chemical Insights identifier. Supports detail (default) and cipher-ivive-chemicals projections. This dataset is intended to be replaced with the ROCprop API.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIvive.exposureSearchIviveChemicalByCichemId({
    cichemId: "CICHEM000255695",
    projection: IviveChemicalProjection.Detail,
  });
  // TODO: Handle 'response' of type IviveChemicalProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureIvive.ExposureSearchIviveChemicalByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIvive
  .exposureSearchIviveChemicalByCichemId({
    cichemId: "CICHEM000255695",
    projection: IviveChemicalProjection.Detail,
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IviveChemicalProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Internal chemical identifier used by Chemical Insights. |
| <code>projection?</code> | <code>[IviveChemicalProjection](src/models/ivive-chemical-projection.ts)</code> | Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with display-formatted values). Case-insensitive. Default: detail. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIvive.exposureSearchIviveChemicalByCichemId(request)`

- **OnSuccess**: <code>[IviveChemicalProjectionResponse](src/models/unions/ivive-chemical-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureIvive.ExposureSearchIviveChemicalByCichemIdError](src/resources/exposure-ivive.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIvive.exposureSearchIviveChemicalByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IviveChemicalProjectionResponse[], ExposureIvive.ExposureSearchIviveChemicalByCichemIdError&gt;</code>, with `result.value` of type <code>[IviveChemicalProjectionResponse](src/models/unions/ivive-chemical-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureHttk

> Source: [ExposureHttk](src/resources/exposure-httk.ts)

<details>
<summary><code>exposureBatchSearchHttkByCichemId(request: ExposureHttk.ExposureBatchSearchHttkByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;HttkFullResponse[], ExposureHttk.ExposureBatchSearchHttkByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns toxicokinetic parameters predicted using HTTK models, including chemical half-life and total clearance, for multiple Chemical Insights identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureHttk.exposureBatchSearchHttkByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type HttkFullResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureHttk.ExposureBatchSearchHttkByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureHttk
  .exposureBatchSearchHttkByCichemId({ body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] } })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HttkFullResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[HttkBatchRequest](src/models/httk-batch-request.ts)</code> | Batch search request with CiChem IDs |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureHttk.exposureBatchSearchHttkByCichemId(request)`

- **OnSuccess**: <code>[HttkFullResponse](src/models/httk-full-response.ts)[]</code>
- **OnError**: throws <code>[ExposureHttk.ExposureBatchSearchHttkByCichemIdError](src/resources/exposure-httk.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureHttk.exposureBatchSearchHttkByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HttkFullResponse[], ExposureHttk.ExposureBatchSearchHttkByCichemIdError&gt;</code>, with `result.value` of type <code>[HttkFullResponse](src/models/httk-full-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListHttk(request?: ExposureHttk.ExposureListHttkRequest, options?: RequestOptions): ApiPromise&lt;HttkListResponse, ExposureHttk.ExposureListHttkError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full HTTK records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureHttk.exposureListHttk();
  // TODO: Handle 'response' of type HttkListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureHttk.ExposureListHttkError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureHttk.exposureListHttk().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HttkListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureHttk.exposureListHttk(request)`

- **OnSuccess**: <code>[HttkListResponse](src/models/httk-list-response.ts)</code>
- **OnError**: throws <code>[ExposureHttk.ExposureListHttkError](src/resources/exposure-httk.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureHttk.exposureListHttk(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HttkListResponse, ExposureHttk.ExposureListHttkError&gt;</code>, with `result.value` of type <code>[HttkListResponse](src/models/httk-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchHttkByCichemId(request: ExposureHttk.ExposureSearchHttkByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;HttkFullResponse[], ExposureHttk.ExposureSearchHttkByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns toxicokinetic parameters predicted using HTTK models, including chemical half-life and total clearance, for a specific Chemical Insights identifier. 

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureHttk.exposureSearchHttkByCichemId({ cichemId: "CICHEM000255695" });
  // TODO: Handle 'response' of type HttkFullResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureHttk.ExposureSearchHttkByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureHttk
  .exposureSearchHttkByCichemId({ cichemId: "CICHEM000255695" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HttkFullResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Internal chemical identifier used by Chemical Insights. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureHttk.exposureSearchHttkByCichemId(request)`

- **OnSuccess**: <code>[HttkFullResponse](src/models/httk-full-response.ts)[]</code>
- **OnError**: throws <code>[ExposureHttk.ExposureSearchHttkByCichemIdError](src/resources/exposure-httk.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureHttk.exposureSearchHttkByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HttkFullResponse[], ExposureHttk.ExposureSearchHttkByCichemIdError&gt;</code>, with `result.value` of type <code>[HttkFullResponse](src/models/httk-full-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureInVitroTk

> Source: [ExposureInVitroTk](src/resources/exposure-in-vitro-tk.ts)

<details>
<summary><code>exposureBatchSearchInVitroTkByCichemId(request: ExposureInVitroTk.ExposureBatchSearchInVitroTkByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;InVitroTkFullResponse[], ExposureInVitroTk.ExposureBatchSearchInVitroTkByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns in vitro measurements of toxicokinetic properties, including chemical-specific intrinsic hepatic clearance (Clint) and fraction unbound in plasma (fup), for multiple Chemical Insights identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureInVitroTk.exposureBatchSearchInVitroTkByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type InVitroTkFullResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureInVitroTk.ExposureBatchSearchInVitroTkByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureInVitroTk
  .exposureBatchSearchInVitroTkByCichemId({ body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] } })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type InVitroTkFullResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[InVitroTkBatchRequest](src/models/in-vitro-tk-batch-request.ts)</code> | Batch search request with CiChem IDs |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureInVitroTk.exposureBatchSearchInVitroTkByCichemId(request)`

- **OnSuccess**: <code>[InVitroTkFullResponse](src/models/in-vitro-tk-full-response.ts)[]</code>
- **OnError**: throws <code>[ExposureInVitroTk.ExposureBatchSearchInVitroTkByCichemIdError](src/resources/exposure-in-vitro-tk.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureInVitroTk.exposureBatchSearchInVitroTkByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;InVitroTkFullResponse[], ExposureInVitroTk.ExposureBatchSearchInVitroTkByCichemIdError&gt;</code>, with `result.value` of type <code>[InVitroTkFullResponse](src/models/in-vitro-tk-full-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListInVitroTk(request?: ExposureInVitroTk.ExposureListInVitroTkRequest, options?: RequestOptions): ApiPromise&lt;InVitroTkListResponse, ExposureInVitroTk.ExposureListInVitroTkError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full in vitro TK records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureInVitroTk.exposureListInVitroTk();
  // TODO: Handle 'response' of type InVitroTkListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureInVitroTk.ExposureListInVitroTkError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureInVitroTk.exposureListInVitroTk().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type InVitroTkListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureInVitroTk.exposureListInVitroTk(request)`

- **OnSuccess**: <code>[InVitroTkListResponse](src/models/in-vitro-tk-list-response.ts)</code>
- **OnError**: throws <code>[ExposureInVitroTk.ExposureListInVitroTkError](src/resources/exposure-in-vitro-tk.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureInVitroTk.exposureListInVitroTk(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;InVitroTkListResponse, ExposureInVitroTk.ExposureListInVitroTkError&gt;</code>, with `result.value` of type <code>[InVitroTkListResponse](src/models/in-vitro-tk-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchInVitroTkByCichemId(request: ExposureInVitroTk.ExposureSearchInVitroTkByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;InVitroTkFullResponse[], ExposureInVitroTk.ExposureSearchInVitroTkByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns in vitro measurements of toxicokinetic properties, including chemical-specific intrinsic hepatic clearance (Clint) and fraction unbound in plasma (fup), for a specific Chemical Insights identifier. 

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureInVitroTk.exposureSearchInVitroTkByCichemId({
    cichemId: "CICHEM000255695",
  });
  // TODO: Handle 'response' of type InVitroTkFullResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureInVitroTk.ExposureSearchInVitroTkByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureInVitroTk
  .exposureSearchInVitroTkByCichemId({ cichemId: "CICHEM000255695" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type InVitroTkFullResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Internal chemical identifier used by Chemical Insights. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureInVitroTk.exposureSearchInVitroTkByCichemId(request)`

- **OnSuccess**: <code>[InVitroTkFullResponse](src/models/in-vitro-tk-full-response.ts)[]</code>
- **OnError**: throws <code>[ExposureInVitroTk.ExposureSearchInVitroTkByCichemIdError](src/resources/exposure-in-vitro-tk.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureInVitroTk.exposureSearchInVitroTkByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;InVitroTkFullResponse[], ExposureInVitroTk.ExposureSearchInVitroTkByCichemIdError&gt;</code>, with `result.value` of type <code>[InVitroTkFullResponse](src/models/in-vitro-tk-full-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureIviveInVivo

> Source: [ExposureIviveInVivo](src/resources/exposure-ivive-in-vivo.ts)

<details>
<summary><code>exposureBatchSearchIviveInVivoByCichemId(request: ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;IviveInVivoFullResponse[], ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for multiple Chemical Insights identifiers. Human data are used by default when available.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIviveInVivo.exposureBatchSearchIviveInVivoByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type IviveInVivoFullResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIviveInVivo
  .exposureBatchSearchIviveInVivoByCichemId({ body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] } })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IviveInVivoFullResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[IviveInVivoBatchRequest](src/models/ivive-in-vivo-batch-request.ts)</code> | Batch search request with CiChem IDs |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIviveInVivo.exposureBatchSearchIviveInVivoByCichemId(request)`

- **OnSuccess**: <code>[IviveInVivoFullResponse](src/models/ivive-in-vivo-full-response.ts)[]</code>
- **OnError**: throws <code>[ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdError](src/resources/exposure-ivive-in-vivo.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIviveInVivo.exposureBatchSearchIviveInVivoByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IviveInVivoFullResponse[], ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdError&gt;</code>, with `result.value` of type <code>[IviveInVivoFullResponse](src/models/ivive-in-vivo-full-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListIviveInVivo(request?: ExposureIviveInVivo.ExposureListIviveInVivoRequest, options?: RequestOptions): ApiPromise&lt;IviveInVivoListResponse, ExposureIviveInVivo.ExposureListIviveInVivoError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full in vivo records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIviveInVivo.exposureListIviveInVivo();
  // TODO: Handle 'response' of type IviveInVivoListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureIviveInVivo.ExposureListIviveInVivoError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIviveInVivo.exposureListIviveInVivo().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IviveInVivoListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIviveInVivo.exposureListIviveInVivo(request)`

- **OnSuccess**: <code>[IviveInVivoListResponse](src/models/ivive-in-vivo-list-response.ts)</code>
- **OnError**: throws <code>[ExposureIviveInVivo.ExposureListIviveInVivoError](src/resources/exposure-ivive-in-vivo.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIviveInVivo.exposureListIviveInVivo(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IviveInVivoListResponse, ExposureIviveInVivo.ExposureListIviveInVivoError&gt;</code>, with `result.value` of type <code>[IviveInVivoListResponse](src/models/ivive-in-vivo-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchIviveInVivoByCichemId(request: ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;IviveInVivoFullResponse[], ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for a specific Chemical Insights identifier. Human data are used by default when available. 

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureIviveInVivo.exposureSearchIviveInVivoByCichemId({
    cichemId: "CICHEM000255695",
  });
  // TODO: Handle 'response' of type IviveInVivoFullResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureIviveInVivo
  .exposureSearchIviveInVivoByCichemId({ cichemId: "CICHEM000255695" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type IviveInVivoFullResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Internal chemical identifier used by Chemical Insights. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureIviveInVivo.exposureSearchIviveInVivoByCichemId(request)`

- **OnSuccess**: <code>[IviveInVivoFullResponse](src/models/ivive-in-vivo-full-response.ts)[]</code>
- **OnError**: throws <code>[ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdError](src/resources/exposure-ivive-in-vivo.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureIviveInVivo.exposureSearchIviveInVivoByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;IviveInVivoFullResponse[], ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdError&gt;</code>, with `result.value` of type <code>[IviveInVivoFullResponse](src/models/ivive-in-vivo-full-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureTkSummary

> Source: [ExposureTkSummary](src/resources/exposure-tk-summary.ts)

<details>
<summary><code>exposureListTkExecSummary(options?: RequestOptions): ApiPromise&lt;HttkMetricsResponse[], ExposureTkSummary.ExposureListTkExecSummaryError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns aggregated metrics across HTTK and IVIVE data including unique chemical counts, in-vivo data (human and animal), and HTTK measurements (measured and predicted).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureTkSummary.exposureListTkExecSummary();
  // TODO: Handle 'response' of type HttkMetricsResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureTkSummary.ExposureListTkExecSummaryError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureTkSummary.exposureListTkExecSummary().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HttkMetricsResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureTkSummary.exposureListTkExecSummary()`

- **OnSuccess**: <code>[HttkMetricsResponse](src/models/httk-metrics-response.ts)[]</code>
- **OnError**: throws <code>[ExposureTkSummary.ExposureListTkExecSummaryError](src/resources/exposure-tk-summary.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureTkSummary.exposureListTkExecSummary().asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HttkMetricsResponse[], ExposureTkSummary.ExposureListTkExecSummaryError&gt;</code>, with `result.value` of type <code>[HttkMetricsResponse](src/models/httk-metrics-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchTkExecSummaryByCichemId(request: ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;TkExecSummaryResponse[], ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns a summary of TK data availability for a specific chemical identifier across multiple tables. Checks existence in mv_chemicals, mv_httk, mv_invivo (human), mv_invivo (non-human), and mv_ivive tables.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureTkSummary.exposureSearchTkExecSummaryByCichemId({
    cichemId: "CICHEM000255273",
  });
  // TODO: Handle 'response' of type TkExecSummaryResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureTkSummary
  .exposureSearchTkExecSummaryByCichemId({ cichemId: "CICHEM000255273" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type TkExecSummaryResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureTkSummary.exposureSearchTkExecSummaryByCichemId(request)`

- **OnSuccess**: <code>[TkExecSummaryResponse](src/models/tk-exec-summary-response.ts)[]</code>
- **OnError**: throws <code>[ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdError](src/resources/exposure-tk-summary.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureTkSummary.exposureSearchTkExecSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;TkExecSummaryResponse[], ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[TkExecSummaryResponse](src/models/tk-exec-summary-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureMedia

> Source: [ExposureMedia](src/resources/exposure-media.ts)

<details>
<summary><code>exposureBatchSearchSampleSummaryByCichemId(request: ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;SampleSummaryProjectionResponse[], ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sample summaries for multiple chemical IDs. Supports projection selection via the projection query parameter.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureMedia.exposureBatchSearchSampleSummaryByCichemId({
    projection: SampleSummaryProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type SampleSummaryProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureMedia
  .exposureBatchSearchSampleSummaryByCichemId({
    projection: SampleSummaryProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type SampleSummaryProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[SampleSummaryProjection](src/models/sample-summary-projection.ts)</code> | Case-insensitive response projection. Allowed values:<br>- detail (default): full dataset with all available fields<br>- cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by source and medium |
| <code>body</code> | <code>[SampleSummaryBatchRequest](src/models/sample-summary-batch-request.ts)</code> | Batch request with chemical IDs |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureMedia.exposureBatchSearchSampleSummaryByCichemId(request)`

- **OnSuccess**: <code>[SampleSummaryProjectionResponse](src/models/unions/sample-summary-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdError](src/resources/exposure-media.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureMedia.exposureBatchSearchSampleSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;SampleSummaryProjectionResponse[], ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[SampleSummaryProjectionResponse](src/models/unions/sample-summary-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureBatchSearchStudyDetectionByCichemId(request: ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;StudyDetectionProjectionResponse[], ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns study detection records for multiple chemical IDs. Supports projection selection via the projection query parameter.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureMedia.exposureBatchSearchStudyDetectionByCichemId({
    projection: StudyDetectionProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type StudyDetectionProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureMedia
  .exposureBatchSearchStudyDetectionByCichemId({
    projection: StudyDetectionProjection.Detail,
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type StudyDetectionProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection?</code> | <code>[StudyDetectionProjection](src/models/study-detection-projection.ts)</code> | Case-insensitive response projection. Allowed values:<br>- detail (default): full projection with all available fields<br>- cipher-grp-pop-by-source: aggregated study counts by source and medium<br>- cipher-grp-pop-by-country: aggregated study counts by country and medium |
| <code>body</code> | <code>[StudyDetectionBatchRequest](src/models/study-detection-batch-request.ts)</code> | Batch request with chemical IDs |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureMedia.exposureBatchSearchStudyDetectionByCichemId(request)`

- **OnSuccess**: <code>[StudyDetectionProjectionResponse](src/models/unions/study-detection-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdError](src/resources/exposure-media.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureMedia.exposureBatchSearchStudyDetectionByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;StudyDetectionProjectionResponse[], ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdError&gt;</code>, with `result.value` of type <code>[StudyDetectionProjectionResponse](src/models/unions/study-detection-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureGetMediaByCichemId(request: ExposureMedia.ExposureGetMediaByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;MediaResponse[], ExposureMedia.ExposureGetMediaByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns distinct harmonized medium values for a specific CICHEM ID from sample summaries (with detection_count > 0) and study detections.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureMedia.exposureGetMediaByCichemId({ cichemId: "CICHEM000200063" });
  // TODO: Handle 'response' of type MediaResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureMedia.ExposureGetMediaByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureMedia
  .exposureGetMediaByCichemId({ cichemId: "CICHEM000200063" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type MediaResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | CICHEM identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureMedia.exposureGetMediaByCichemId(request)`

- **OnSuccess**: <code>[MediaResponse](src/models/media-response.ts)[]</code>
- **OnError**: throws <code>[ExposureMedia.ExposureGetMediaByCichemIdError](src/resources/exposure-media.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureMedia.exposureGetMediaByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;MediaResponse[], ExposureMedia.ExposureGetMediaByCichemIdError&gt;</code>, with `result.value` of type <code>[MediaResponse](src/models/media-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureGetSampleSummaryByCichemId(request: ExposureMedia.ExposureGetSampleSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;SampleSummaryProjectionResponse[], ExposureMedia.ExposureGetSampleSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sample summaries for the given chemical ID. Supports optional projection parameter to control response detail level.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureMedia.exposureGetSampleSummaryByCichemId({
    cichemId: "DTXCID...",
    projection: SampleSummaryProjection.Detail,
  });
  // TODO: Handle 'response' of type SampleSummaryProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureMedia.ExposureGetSampleSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureMedia
  .exposureGetSampleSummaryByCichemId({ cichemId: "DTXCID...", projection: SampleSummaryProjection.Detail })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type SampleSummaryProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical identifier |
| <code>projection?</code> | <code>[SampleSummaryProjection](src/models/sample-summary-projection.ts)</code> | Case-insensitive response projection. Allowed values:<br>- detail (default): full dataset with all available fields<br>- cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by source and medium |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureMedia.exposureGetSampleSummaryByCichemId(request)`

- **OnSuccess**: <code>[SampleSummaryProjectionResponse](src/models/unions/sample-summary-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureMedia.ExposureGetSampleSummaryByCichemIdError](src/resources/exposure-media.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureMedia.exposureGetSampleSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;SampleSummaryProjectionResponse[], ExposureMedia.ExposureGetSampleSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[SampleSummaryProjectionResponse](src/models/unions/sample-summary-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureGetStudyDetectionByCichemId(request: ExposureMedia.ExposureGetStudyDetectionByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;StudyDetectionProjectionResponse[], ExposureMedia.ExposureGetStudyDetectionByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns study detection records for the given chemical ID. Supports optional projection parameter to control response detail level.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureMedia.exposureGetStudyDetectionByCichemId({
    cichemId: "DTXCID...",
    projection: StudyDetectionProjection.Detail,
  });
  // TODO: Handle 'response' of type StudyDetectionProjectionResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureMedia.ExposureGetStudyDetectionByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureMedia
  .exposureGetStudyDetectionByCichemId({ cichemId: "DTXCID...", projection: StudyDetectionProjection.Detail })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type StudyDetectionProjectionResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical identifier |
| <code>projection?</code> | <code>[StudyDetectionProjection](src/models/study-detection-projection.ts)</code> | Case-insensitive response projection. Allowed values:<br>- detail (default): full projection with all available fields<br>- cipher-grp-pop-by-source: aggregated study counts by source and medium<br>- cipher-grp-pop-by-country: aggregated study counts by country and medium |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureMedia.exposureGetStudyDetectionByCichemId(request)`

- **OnSuccess**: <code>[StudyDetectionProjectionResponse](src/models/unions/study-detection-projection-response.ts)[]</code>
- **OnError**: throws <code>[ExposureMedia.ExposureGetStudyDetectionByCichemIdError](src/resources/exposure-media.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureMedia.exposureGetStudyDetectionByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;StudyDetectionProjectionResponse[], ExposureMedia.ExposureGetStudyDetectionByCichemIdError&gt;</code>, with `result.value` of type <code>[StudyDetectionProjectionResponse](src/models/unions/study-detection-projection-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListMedia(options?: RequestOptions): ApiPromise&lt;MediaResponse[], ExposureMedia.ExposureListMediaError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all distinct harmonized medium values from sample summaries (with detection_count > 0) and study detections.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureMedia.exposureListMedia();
  // TODO: Handle 'response' of type MediaResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureMedia.ExposureListMediaError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureMedia.exposureListMedia().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type MediaResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureMedia.exposureListMedia()`

- **OnSuccess**: <code>[MediaResponse](src/models/media-response.ts)[]</code>
- **OnError**: throws <code>[ExposureMedia.ExposureListMediaError](src/resources/exposure-media.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureMedia.exposureListMedia().asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;MediaResponse[], ExposureMedia.ExposureListMediaError&gt;</code>, with `result.value` of type <code>[MediaResponse](src/models/media-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListSampleSummary(request?: ExposureMedia.ExposureListSampleSummaryRequest, options?: RequestOptions): ApiPromise&lt;SampleSummaryListResponse, ExposureMedia.ExposureListSampleSummaryError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full sample summaries records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureMedia.exposureListSampleSummary();
  // TODO: Handle 'response' of type SampleSummaryListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureMedia.ExposureListSampleSummaryError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureMedia.exposureListSampleSummary().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type SampleSummaryListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureMedia.exposureListSampleSummary(request)`

- **OnSuccess**: <code>[SampleSummaryListResponse](src/models/sample-summary-list-response.ts)</code>
- **OnError**: throws <code>[ExposureMedia.ExposureListSampleSummaryError](src/resources/exposure-media.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureMedia.exposureListSampleSummary(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;SampleSummaryListResponse, ExposureMedia.ExposureListSampleSummaryError&gt;</code>, with `result.value` of type <code>[SampleSummaryListResponse](src/models/sample-summary-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListStudyDetection(request?: ExposureMedia.ExposureListStudyDetectionRequest, options?: RequestOptions): ApiPromise&lt;StudyDetectionListResponse, ExposureMedia.ExposureListStudyDetectionError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full study detections records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureMedia.exposureListStudyDetection();
  // TODO: Handle 'response' of type StudyDetectionListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureMedia.ExposureListStudyDetectionError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureMedia.exposureListStudyDetection().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type StudyDetectionListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureMedia.exposureListStudyDetection(request)`

- **OnSuccess**: <code>[StudyDetectionListResponse](src/models/study-detection-list-response.ts)</code>
- **OnError**: throws <code>[ExposureMedia.ExposureListStudyDetectionError](src/resources/exposure-media.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureMedia.exposureListStudyDetection(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;StudyDetectionListResponse, ExposureMedia.ExposureListStudyDetectionError&gt;</code>, with `result.value` of type <code>[StudyDetectionListResponse](src/models/study-detection-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureCdrConsumer

> Source: [ExposureCdrConsumer](src/resources/exposure-cdr-consumer.ts)

<details>
<summary><code>exposureBatchSearchCdrConsumerDataByCichemId(request: ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;CdrConsumerDataFullSearchResponse, ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns CDR consumer data records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCdrConsumer.exposureBatchSearchCdrConsumerDataByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type CdrConsumerDataFullSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCdrConsumer
  .exposureBatchSearchCdrConsumerDataByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CdrConsumerDataFullSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[CdrConsumerDataBatchRequest](src/models/cdr-consumer-data-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCdrConsumer.exposureBatchSearchCdrConsumerDataByCichemId(request)`

- **OnSuccess**: <code>[CdrConsumerDataFullSearchResponse](src/models/cdr-consumer-data-full-search-response.ts)</code>
- **OnError**: throws <code>[ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdError](src/resources/exposure-cdr-consumer.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCdrConsumer.exposureBatchSearchCdrConsumerDataByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CdrConsumerDataFullSearchResponse, ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdError&gt;</code>, with `result.value` of type <code>[CdrConsumerDataFullSearchResponse](src/models/cdr-consumer-data-full-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureBatchSearchCdrConsumerSummaryByCichemId(request: ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;CdrConsumerSummaryFullSearchResponse, ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns CDR consumer summary records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCdrConsumer.exposureBatchSearchCdrConsumerSummaryByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type CdrConsumerSummaryFullSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCdrConsumer
  .exposureBatchSearchCdrConsumerSummaryByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CdrConsumerSummaryFullSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[CdrConsumerSummaryBatchRequest](src/models/cdr-consumer-summary-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCdrConsumer.exposureBatchSearchCdrConsumerSummaryByCichemId(request)`

- **OnSuccess**: <code>[CdrConsumerSummaryFullSearchResponse](src/models/cdr-consumer-summary-full-search-response.ts)</code>
- **OnError**: throws <code>[ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdError](src/resources/exposure-cdr-consumer.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCdrConsumer.exposureBatchSearchCdrConsumerSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CdrConsumerSummaryFullSearchResponse, ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[CdrConsumerSummaryFullSearchResponse](src/models/cdr-consumer-summary-full-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListCdrConsumerData(request?: ExposureCdrConsumer.ExposureListCdrConsumerDataRequest, options?: RequestOptions): ApiPromise&lt;CdrConsumerDataListResponse, ExposureCdrConsumer.ExposureListCdrConsumerDataError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full CDR consumer data records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCdrConsumer.exposureListCdrConsumerData();
  // TODO: Handle 'response' of type CdrConsumerDataListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureCdrConsumer.ExposureListCdrConsumerDataError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCdrConsumer.exposureListCdrConsumerData().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CdrConsumerDataListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCdrConsumer.exposureListCdrConsumerData(request)`

- **OnSuccess**: <code>[CdrConsumerDataListResponse](src/models/cdr-consumer-data-list-response.ts)</code>
- **OnError**: throws <code>[ExposureCdrConsumer.ExposureListCdrConsumerDataError](src/resources/exposure-cdr-consumer.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCdrConsumer.exposureListCdrConsumerData(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CdrConsumerDataListResponse, ExposureCdrConsumer.ExposureListCdrConsumerDataError&gt;</code>, with `result.value` of type <code>[CdrConsumerDataListResponse](src/models/cdr-consumer-data-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListCdrConsumerSummary(request?: ExposureCdrConsumer.ExposureListCdrConsumerSummaryRequest, options?: RequestOptions): ApiPromise&lt;CdrConsumerSummaryListResponse, ExposureCdrConsumer.ExposureListCdrConsumerSummaryError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full CDR consumer summary records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCdrConsumer.exposureListCdrConsumerSummary();
  // TODO: Handle 'response' of type CdrConsumerSummaryListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureCdrConsumer.ExposureListCdrConsumerSummaryError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCdrConsumer.exposureListCdrConsumerSummary().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CdrConsumerSummaryListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCdrConsumer.exposureListCdrConsumerSummary(request)`

- **OnSuccess**: <code>[CdrConsumerSummaryListResponse](src/models/cdr-consumer-summary-list-response.ts)</code>
- **OnError**: throws <code>[ExposureCdrConsumer.ExposureListCdrConsumerSummaryError](src/resources/exposure-cdr-consumer.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCdrConsumer.exposureListCdrConsumerSummary(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CdrConsumerSummaryListResponse, ExposureCdrConsumer.ExposureListCdrConsumerSummaryError&gt;</code>, with `result.value` of type <code>[CdrConsumerSummaryListResponse](src/models/cdr-consumer-summary-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchCdrConsumerDataByCichemId(request: ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;CdrConsumerDataResponse, ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns CDR consumer and commercial use data for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCdrConsumer.exposureSearchCdrConsumerDataByCichemId({
    cichemId: "CICHEM-12345",
  });
  // TODO: Handle 'response' of type CdrConsumerDataResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCdrConsumer
  .exposureSearchCdrConsumerDataByCichemId({ cichemId: "CICHEM-12345" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CdrConsumerDataResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Registry of Chemicals Identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCdrConsumer.exposureSearchCdrConsumerDataByCichemId(request)`

- **OnSuccess**: <code>[CdrConsumerDataResponse](src/models/cdr-consumer-data-response.ts)</code>
- **OnError**: throws <code>[ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdError](src/resources/exposure-cdr-consumer.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCdrConsumer.exposureSearchCdrConsumerDataByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CdrConsumerDataResponse, ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdError&gt;</code>, with `result.value` of type <code>[CdrConsumerDataResponse](src/models/cdr-consumer-data-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchCdrConsumerSummaryByCichemId(request: ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;CdrConsumerSummaryResponse, ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns summary of commercial or consumer use categories for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCdrConsumer.exposureSearchCdrConsumerSummaryByCichemId({
    cichemId: "CICHEM-12345",
  });
  // TODO: Handle 'response' of type CdrConsumerSummaryResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCdrConsumer
  .exposureSearchCdrConsumerSummaryByCichemId({ cichemId: "CICHEM-12345" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CdrConsumerSummaryResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Registry of Chemicals Identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCdrConsumer.exposureSearchCdrConsumerSummaryByCichemId(request)`

- **OnSuccess**: <code>[CdrConsumerSummaryResponse](src/models/cdr-consumer-summary-response.ts)</code>
- **OnError**: throws <code>[ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdError](src/resources/exposure-cdr-consumer.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCdrConsumer.exposureSearchCdrConsumerSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CdrConsumerSummaryResponse, ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[CdrConsumerSummaryResponse](src/models/cdr-consumer-summary-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureCdrIndustrial

> Source: [ExposureCdrIndustrial](src/resources/exposure-cdr-industrial.ts)

<details>
<summary><code>exposureBatchSearchCdrIndustrialDataByCichemId(request: ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;CdrIndustrialDataFullSearchResponse, ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns CDR industrial data records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCdrIndustrial.exposureBatchSearchCdrIndustrialDataByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type CdrIndustrialDataFullSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCdrIndustrial
  .exposureBatchSearchCdrIndustrialDataByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CdrIndustrialDataFullSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[CdrIndustrialDataBatchRequest](src/models/cdr-industrial-data-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCdrIndustrial.exposureBatchSearchCdrIndustrialDataByCichemId(request)`

- **OnSuccess**: <code>[CdrIndustrialDataFullSearchResponse](src/models/cdr-industrial-data-full-search-response.ts)</code>
- **OnError**: throws <code>[ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdError](src/resources/exposure-cdr-industrial.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCdrIndustrial.exposureBatchSearchCdrIndustrialDataByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CdrIndustrialDataFullSearchResponse, ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdError&gt;</code>, with `result.value` of type <code>[CdrIndustrialDataFullSearchResponse](src/models/cdr-industrial-data-full-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureBatchSearchCdrIndustrialSummaryByCichemId(request: ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;CdrIndustrialSummaryFullSearchResponse, ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns CDR industrial summary records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCdrIndustrial.exposureBatchSearchCdrIndustrialSummaryByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type CdrIndustrialSummaryFullSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCdrIndustrial
  .exposureBatchSearchCdrIndustrialSummaryByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CdrIndustrialSummaryFullSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[CdrIndustrialSummaryBatchRequest](src/models/cdr-industrial-summary-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCdrIndustrial.exposureBatchSearchCdrIndustrialSummaryByCichemId(request)`

- **OnSuccess**: <code>[CdrIndustrialSummaryFullSearchResponse](src/models/cdr-industrial-summary-full-search-response.ts)</code>
- **OnError**: throws <code>[ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdError](src/resources/exposure-cdr-industrial.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCdrIndustrial.exposureBatchSearchCdrIndustrialSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CdrIndustrialSummaryFullSearchResponse, ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[CdrIndustrialSummaryFullSearchResponse](src/models/cdr-industrial-summary-full-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListCdrIndustrialData(request?: ExposureCdrIndustrial.ExposureListCdrIndustrialDataRequest, options?: RequestOptions): ApiPromise&lt;CdrIndustrialDataListResponse, ExposureCdrIndustrial.ExposureListCdrIndustrialDataError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full CDR industrial data records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCdrIndustrial.exposureListCdrIndustrialData();
  // TODO: Handle 'response' of type CdrIndustrialDataListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureCdrIndustrial.ExposureListCdrIndustrialDataError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCdrIndustrial.exposureListCdrIndustrialData().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CdrIndustrialDataListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCdrIndustrial.exposureListCdrIndustrialData(request)`

- **OnSuccess**: <code>[CdrIndustrialDataListResponse](src/models/cdr-industrial-data-list-response.ts)</code>
- **OnError**: throws <code>[ExposureCdrIndustrial.ExposureListCdrIndustrialDataError](src/resources/exposure-cdr-industrial.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCdrIndustrial.exposureListCdrIndustrialData(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CdrIndustrialDataListResponse, ExposureCdrIndustrial.ExposureListCdrIndustrialDataError&gt;</code>, with `result.value` of type <code>[CdrIndustrialDataListResponse](src/models/cdr-industrial-data-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListCdrIndustrialSummary(request?: ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryRequest, options?: RequestOptions): ApiPromise&lt;CdrIndustrialSummaryListResponse, ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full CDR industrial summary records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCdrIndustrial.exposureListCdrIndustrialSummary();
  // TODO: Handle 'response' of type CdrIndustrialSummaryListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCdrIndustrial.exposureListCdrIndustrialSummary().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CdrIndustrialSummaryListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCdrIndustrial.exposureListCdrIndustrialSummary(request)`

- **OnSuccess**: <code>[CdrIndustrialSummaryListResponse](src/models/cdr-industrial-summary-list-response.ts)</code>
- **OnError**: throws <code>[ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryError](src/resources/exposure-cdr-industrial.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCdrIndustrial.exposureListCdrIndustrialSummary(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CdrIndustrialSummaryListResponse, ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryError&gt;</code>, with `result.value` of type <code>[CdrIndustrialSummaryListResponse](src/models/cdr-industrial-summary-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchCdrIndustrialDataByCichemId(request: ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;CdrIndustrialDataResponse, ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns CDR industrial use data for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCdrIndustrial.exposureSearchCdrIndustrialDataByCichemId({
    cichemId: "CICHEM-12345",
  });
  // TODO: Handle 'response' of type CdrIndustrialDataResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCdrIndustrial
  .exposureSearchCdrIndustrialDataByCichemId({ cichemId: "CICHEM-12345" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CdrIndustrialDataResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Registry of Chemicals Identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCdrIndustrial.exposureSearchCdrIndustrialDataByCichemId(request)`

- **OnSuccess**: <code>[CdrIndustrialDataResponse](src/models/cdr-industrial-data-response.ts)</code>
- **OnError**: throws <code>[ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdError](src/resources/exposure-cdr-industrial.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCdrIndustrial.exposureSearchCdrIndustrialDataByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CdrIndustrialDataResponse, ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdError&gt;</code>, with `result.value` of type <code>[CdrIndustrialDataResponse](src/models/cdr-industrial-data-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchCdrIndustrialSummaryByCichemId(request: ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;CdrIndustrialSummaryResponse, ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns summary of industrial use NAICS categories for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureCdrIndustrial.exposureSearchCdrIndustrialSummaryByCichemId({
    cichemId: "CICHEM-12345",
  });
  // TODO: Handle 'response' of type CdrIndustrialSummaryResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureCdrIndustrial
  .exposureSearchCdrIndustrialSummaryByCichemId({ cichemId: "CICHEM-12345" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type CdrIndustrialSummaryResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Registry of Chemicals Identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureCdrIndustrial.exposureSearchCdrIndustrialSummaryByCichemId(request)`

- **OnSuccess**: <code>[CdrIndustrialSummaryResponse](src/models/cdr-industrial-summary-response.ts)</code>
- **OnError**: throws <code>[ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdError](src/resources/exposure-cdr-industrial.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureCdrIndustrial.exposureSearchCdrIndustrialSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;CdrIndustrialSummaryResponse, ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[CdrIndustrialSummaryResponse](src/models/cdr-industrial-summary-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureUseDefinitions

> Source: [ExposureUseDefinitions](src/resources/exposure-use-definitions.ts)

<details>
<summary><code>exposureListFunctionCategoryDefinition(request?: ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionRequest, options?: RequestOptions): ApiPromise&lt;FunctionCategoryDefinitionListResponse, ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns function category definition records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureUseDefinitions.exposureListFunctionCategoryDefinition();
  // TODO: Handle 'response' of type FunctionCategoryDefinitionListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureUseDefinitions.exposureListFunctionCategoryDefinition().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type FunctionCategoryDefinitionListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureUseDefinitions.exposureListFunctionCategoryDefinition(request)`

- **OnSuccess**: <code>[FunctionCategoryDefinitionListResponse](src/models/function-category-definition-list-response.ts)</code>
- **OnError**: throws <code>[ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionError](src/resources/exposure-use-definitions.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureUseDefinitions.exposureListFunctionCategoryDefinition(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;FunctionCategoryDefinitionListResponse, ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionError&gt;</code>, with `result.value` of type <code>[FunctionCategoryDefinitionListResponse](src/models/function-category-definition-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListListPresenceKeywordDefinition(request?: ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionRequest, options?: RequestOptions): ApiPromise&lt;ListPresenceKeywordDefinitionListResponse, ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns list presence keyword definitions records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureUseDefinitions.exposureListListPresenceKeywordDefinition();
  // TODO: Handle 'response' of type ListPresenceKeywordDefinitionListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureUseDefinitions.exposureListListPresenceKeywordDefinition().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ListPresenceKeywordDefinitionListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureUseDefinitions.exposureListListPresenceKeywordDefinition(request)`

- **OnSuccess**: <code>[ListPresenceKeywordDefinitionListResponse](src/models/list-presence-keyword-definition-list-response.ts)</code>
- **OnError**: throws <code>[ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionError](src/resources/exposure-use-definitions.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureUseDefinitions.exposureListListPresenceKeywordDefinition(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ListPresenceKeywordDefinitionListResponse, ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionError&gt;</code>, with `result.value` of type <code>[ListPresenceKeywordDefinitionListResponse](src/models/list-presence-keyword-definition-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListPucDefinition(request?: ExposureUseDefinitions.ExposureListPucDefinitionRequest, options?: RequestOptions): ApiPromise&lt;PucDefinitionListResponse, ExposureUseDefinitions.ExposureListPucDefinitionError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns PUC definitions records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureUseDefinitions.exposureListPucDefinition();
  // TODO: Handle 'response' of type PucDefinitionListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureUseDefinitions.ExposureListPucDefinitionError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureUseDefinitions.exposureListPucDefinition().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type PucDefinitionListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureUseDefinitions.exposureListPucDefinition(request)`

- **OnSuccess**: <code>[PucDefinitionListResponse](src/models/puc-definition-list-response.ts)</code>
- **OnError**: throws <code>[ExposureUseDefinitions.ExposureListPucDefinitionError](src/resources/exposure-use-definitions.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureUseDefinitions.exposureListPucDefinition(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;PucDefinitionListResponse, ExposureUseDefinitions.ExposureListPucDefinitionError&gt;</code>, with `result.value` of type <code>[PucDefinitionListResponse](src/models/puc-definition-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchFunctionCategoryDefinitionByFunctionCategory(request: ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest, options?: RequestOptions): ApiPromise&lt;FunctionCategoryDefinitionDetailSearchResponse, ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns function category definition records for a given function category value.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response =
    await client.exposureUseDefinitions.exposureSearchFunctionCategoryDefinitionByFunctionCategory({
      functionCategory: "Adhesives and Sealants",
    });
  // TODO: Handle 'response' of type FunctionCategoryDefinitionDetailSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureUseDefinitions
  .exposureSearchFunctionCategoryDefinitionByFunctionCategory({ functionCategory: "Adhesives and Sealants" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type FunctionCategoryDefinitionDetailSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>functionCategory</code> | <code>string</code> | The chemical function category to search for |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureUseDefinitions.exposureSearchFunctionCategoryDefinitionByFunctionCategory(request)`

- **OnSuccess**: <code>[FunctionCategoryDefinitionDetailSearchResponse](src/models/function-category-definition-detail-search-response.ts)</code>
- **OnError**: throws <code>[ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError](src/resources/exposure-use-definitions.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureUseDefinitions.exposureSearchFunctionCategoryDefinitionByFunctionCategory(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;FunctionCategoryDefinitionDetailSearchResponse, ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError&gt;</code>, with `result.value` of type <code>[FunctionCategoryDefinitionDetailSearchResponse](src/models/function-category-definition-detail-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchListPresenceKeywordDefinitionByKeyword(request: ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordRequest, options?: RequestOptions): ApiPromise&lt;ListPresenceKeywordDefinitionDetailSearchResponse, ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns list presence keyword definition records for a given list presence keyword value (exact match).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureUseDefinitions.exposureSearchListPresenceKeywordDefinitionByKeyword({
    keyword: "Cosmetics",
  });
  // TODO: Handle 'response' of type ListPresenceKeywordDefinitionDetailSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureUseDefinitions
  .exposureSearchListPresenceKeywordDefinitionByKeyword({ keyword: "Cosmetics" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ListPresenceKeywordDefinitionDetailSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>keyword</code> | <code>string</code> | The list presence keyword to search for (exact match) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureUseDefinitions.exposureSearchListPresenceKeywordDefinitionByKeyword(request)`

- **OnSuccess**: <code>[ListPresenceKeywordDefinitionDetailSearchResponse](src/models/list-presence-keyword-definition-detail-search-response.ts)</code>
- **OnError**: throws <code>[ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordError](src/resources/exposure-use-definitions.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureUseDefinitions.exposureSearchListPresenceKeywordDefinitionByKeyword(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ListPresenceKeywordDefinitionDetailSearchResponse, ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordError&gt;</code>, with `result.value` of type <code>[ListPresenceKeywordDefinitionDetailSearchResponse](src/models/list-presence-keyword-definition-detail-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchPucDefinitionByPucShort(request: ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortRequest, options?: RequestOptions): ApiPromise&lt;PucDefinitionDetailSearchResponse, ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns PUC definition records for a given PUC short name value (exact match, uses index).

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureUseDefinitions.exposureSearchPucDefinitionByPucShort({
    pucShort: "Arts, Crafts, and Office Supplies_art and craft supplies_paints and finishes",
  });
  // TODO: Handle 'response' of type PucDefinitionDetailSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureUseDefinitions
  .exposureSearchPucDefinitionByPucShort({
    pucShort: "Arts, Crafts, and Office Supplies_art and craft supplies_paints and finishes",
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type PucDefinitionDetailSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>pucShort</code> | <code>string</code> | The PUC short name to search for (exact match) |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureUseDefinitions.exposureSearchPucDefinitionByPucShort(request)`

- **OnSuccess**: <code>[PucDefinitionDetailSearchResponse](src/models/puc-definition-detail-search-response.ts)</code>
- **OnError**: throws <code>[ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortError](src/resources/exposure-use-definitions.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureUseDefinitions.exposureSearchPucDefinitionByPucShort(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;PucDefinitionDetailSearchResponse, ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortError&gt;</code>, with `result.value` of type <code>[PucDefinitionDetailSearchResponse](src/models/puc-definition-detail-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureFunctionalUse

> Source: [ExposureFunctionalUse](src/resources/exposure-functional-use.ts)

<details>
<summary><code>exposureBatchSearchCollectedFunctionalUseByCichemId(request: ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;FunctionalUseFullSearchResponse, ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns collected functional use data records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureFunctionalUse.exposureBatchSearchCollectedFunctionalUseByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type FunctionalUseFullSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureFunctionalUse
  .exposureBatchSearchCollectedFunctionalUseByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type FunctionalUseFullSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[FunctionalUseBatchRequest](src/models/functional-use-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureFunctionalUse.exposureBatchSearchCollectedFunctionalUseByCichemId(request)`

- **OnSuccess**: <code>[FunctionalUseFullSearchResponse](src/models/functional-use-full-search-response.ts)</code>
- **OnError**: throws <code>[ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdError](src/resources/exposure-functional-use.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureFunctionalUse.exposureBatchSearchCollectedFunctionalUseByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;FunctionalUseFullSearchResponse, ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdError&gt;</code>, with `result.value` of type <code>[FunctionalUseFullSearchResponse](src/models/functional-use-full-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureBatchSearchPredictedFunctionalUseByCichemId(request: ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;PredictedFunctionalUseFullSearchResponse, ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns predicted functional use for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureFunctionalUse.exposureBatchSearchPredictedFunctionalUseByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type PredictedFunctionalUseFullSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureFunctionalUse
  .exposureBatchSearchPredictedFunctionalUseByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type PredictedFunctionalUseFullSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[PredictedFunctionalUseBatchRequest](src/models/predicted-functional-use-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureFunctionalUse.exposureBatchSearchPredictedFunctionalUseByCichemId(request)`

- **OnSuccess**: <code>[PredictedFunctionalUseFullSearchResponse](src/models/predicted-functional-use-full-search-response.ts)</code>
- **OnError**: throws <code>[ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdError](src/resources/exposure-functional-use.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureFunctionalUse.exposureBatchSearchPredictedFunctionalUseByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;PredictedFunctionalUseFullSearchResponse, ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdError&gt;</code>, with `result.value` of type <code>[PredictedFunctionalUseFullSearchResponse](src/models/predicted-functional-use-full-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListCollectedFunctionalUse(request?: ExposureFunctionalUse.ExposureListCollectedFunctionalUseRequest, options?: RequestOptions): ApiPromise&lt;FunctionalUseListResponse, ExposureFunctionalUse.ExposureListCollectedFunctionalUseError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full collected functional use records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureFunctionalUse.exposureListCollectedFunctionalUse();
  // TODO: Handle 'response' of type FunctionalUseListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureFunctionalUse.ExposureListCollectedFunctionalUseError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureFunctionalUse.exposureListCollectedFunctionalUse().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type FunctionalUseListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureFunctionalUse.exposureListCollectedFunctionalUse(request)`

- **OnSuccess**: <code>[FunctionalUseListResponse](src/models/functional-use-list-response.ts)</code>
- **OnError**: throws <code>[ExposureFunctionalUse.ExposureListCollectedFunctionalUseError](src/resources/exposure-functional-use.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureFunctionalUse.exposureListCollectedFunctionalUse(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;FunctionalUseListResponse, ExposureFunctionalUse.ExposureListCollectedFunctionalUseError&gt;</code>, with `result.value` of type <code>[FunctionalUseListResponse](src/models/functional-use-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListPredictedFunctionalUse(request?: ExposureFunctionalUse.ExposureListPredictedFunctionalUseRequest, options?: RequestOptions): ApiPromise&lt;PredictedFunctionalUseListResponse, ExposureFunctionalUse.ExposureListPredictedFunctionalUseError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full predicted functional use records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureFunctionalUse.exposureListPredictedFunctionalUse();
  // TODO: Handle 'response' of type PredictedFunctionalUseListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureFunctionalUse.ExposureListPredictedFunctionalUseError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureFunctionalUse.exposureListPredictedFunctionalUse().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type PredictedFunctionalUseListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureFunctionalUse.exposureListPredictedFunctionalUse(request)`

- **OnSuccess**: <code>[PredictedFunctionalUseListResponse](src/models/predicted-functional-use-list-response.ts)</code>
- **OnError**: throws <code>[ExposureFunctionalUse.ExposureListPredictedFunctionalUseError](src/resources/exposure-functional-use.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureFunctionalUse.exposureListPredictedFunctionalUse(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;PredictedFunctionalUseListResponse, ExposureFunctionalUse.ExposureListPredictedFunctionalUseError&gt;</code>, with `result.value` of type <code>[PredictedFunctionalUseListResponse](src/models/predicted-functional-use-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchCollectedFunctionalUseByCichemId(request: ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;FunctionalUseResponse, ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns collected functional use data for a given Chemical Insights Chemical Identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureFunctionalUse.exposureSearchCollectedFunctionalUseByCichemId({
    cichemId: "CICHEM-12345",
  });
  // TODO: Handle 'response' of type FunctionalUseResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureFunctionalUse
  .exposureSearchCollectedFunctionalUseByCichemId({ cichemId: "CICHEM-12345" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type FunctionalUseResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Chemical Identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureFunctionalUse.exposureSearchCollectedFunctionalUseByCichemId(request)`

- **OnSuccess**: <code>[FunctionalUseResponse](src/models/functional-use-response.ts)</code>
- **OnError**: throws <code>[ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdError](src/resources/exposure-functional-use.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureFunctionalUse.exposureSearchCollectedFunctionalUseByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;FunctionalUseResponse, ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdError&gt;</code>, with `result.value` of type <code>[FunctionalUseResponse](src/models/functional-use-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchPredictedFunctionalUseByCichemId(request: ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;PredictedFunctionalUseResponse, ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns predicted functional use data for a given Chemical Insights Chemical Identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureFunctionalUse.exposureSearchPredictedFunctionalUseByCichemId({
    cichemId: "CICHEM-12345",
  });
  // TODO: Handle 'response' of type PredictedFunctionalUseResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureFunctionalUse
  .exposureSearchPredictedFunctionalUseByCichemId({ cichemId: "CICHEM-12345" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type PredictedFunctionalUseResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Chemical Identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureFunctionalUse.exposureSearchPredictedFunctionalUseByCichemId(request)`

- **OnSuccess**: <code>[PredictedFunctionalUseResponse](src/models/predicted-functional-use-response.ts)</code>
- **OnError**: throws <code>[ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdError](src/resources/exposure-functional-use.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureFunctionalUse.exposureSearchPredictedFunctionalUseByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;PredictedFunctionalUseResponse, ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdError&gt;</code>, with `result.value` of type <code>[PredictedFunctionalUseResponse](src/models/predicted-functional-use-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureListPresence

> Source: [ExposureListPresence](src/resources/exposure-list-presence.ts)

<details>
<summary><code>exposureBatchSearchListPresenceByCichemId(request: ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ListPresenceFullSearchResponse, ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns list presence data records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureListPresence.exposureBatchSearchListPresenceByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type ListPresenceFullSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureListPresence
  .exposureBatchSearchListPresenceByCichemId({ body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] } })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ListPresenceFullSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ListPresenceBatchRequest](src/models/list-presence-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureListPresence.exposureBatchSearchListPresenceByCichemId(request)`

- **OnSuccess**: <code>[ListPresenceFullSearchResponse](src/models/list-presence-full-search-response.ts)</code>
- **OnError**: throws <code>[ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdError](src/resources/exposure-list-presence.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureListPresence.exposureBatchSearchListPresenceByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ListPresenceFullSearchResponse, ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdError&gt;</code>, with `result.value` of type <code>[ListPresenceFullSearchResponse](src/models/list-presence-full-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListListPresence(request?: ExposureListPresence.ExposureListListPresenceRequest, options?: RequestOptions): ApiPromise&lt;ListPresenceListResponse, ExposureListPresence.ExposureListListPresenceError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full list presence records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureListPresence.exposureListListPresence();
  // TODO: Handle 'response' of type ListPresenceListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureListPresence.ExposureListListPresenceError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureListPresence.exposureListListPresence().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ListPresenceListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureListPresence.exposureListListPresence(request)`

- **OnSuccess**: <code>[ListPresenceListResponse](src/models/list-presence-list-response.ts)</code>
- **OnError**: throws <code>[ExposureListPresence.ExposureListListPresenceError](src/resources/exposure-list-presence.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureListPresence.exposureListListPresence(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ListPresenceListResponse, ExposureListPresence.ExposureListListPresenceError&gt;</code>, with `result.value` of type <code>[ListPresenceListResponse](src/models/list-presence-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchListPresenceByCichemId(request: ExposureListPresence.ExposureSearchListPresenceByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ListPresenceResponse, ExposureListPresence.ExposureSearchListPresenceByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns list presence data for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureListPresence.exposureSearchListPresenceByCichemId({
    cichemId: "CICHEM-12345",
  });
  // TODO: Handle 'response' of type ListPresenceResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureListPresence.ExposureSearchListPresenceByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureListPresence
  .exposureSearchListPresenceByCichemId({ cichemId: "CICHEM-12345" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ListPresenceResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Registry of Chemicals Identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureListPresence.exposureSearchListPresenceByCichemId(request)`

- **OnSuccess**: <code>[ListPresenceResponse](src/models/list-presence-response.ts)</code>
- **OnError**: throws <code>[ExposureListPresence.ExposureSearchListPresenceByCichemIdError](src/resources/exposure-list-presence.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureListPresence.exposureSearchListPresenceByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ListPresenceResponse, ExposureListPresence.ExposureSearchListPresenceByCichemIdError&gt;</code>, with `result.value` of type <code>[ListPresenceResponse](src/models/list-presence-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureProducts

> Source: [ExposureProducts](src/resources/exposure-products.ts)

<details>
<summary><code>exposureBatchSearchProductCategoryByCichemId(request: ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ProductCategoryFullSearchResponse, ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns product category records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureProducts.exposureBatchSearchProductCategoryByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type ProductCategoryFullSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureProducts
  .exposureBatchSearchProductCategoryByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ProductCategoryFullSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ProductCategoryBatchRequest](src/models/product-category-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureProducts.exposureBatchSearchProductCategoryByCichemId(request)`

- **OnSuccess**: <code>[ProductCategoryFullSearchResponse](src/models/product-category-full-search-response.ts)</code>
- **OnError**: throws <code>[ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdError](src/resources/exposure-products.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureProducts.exposureBatchSearchProductCategoryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ProductCategoryFullSearchResponse, ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdError&gt;</code>, with `result.value` of type <code>[ProductCategoryFullSearchResponse](src/models/product-category-full-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureBatchSearchProductCompositionByCichemId(request: ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ProductCompositionFullSearchResponse, ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns product composition records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureProducts.exposureBatchSearchProductCompositionByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  });
  // TODO: Handle 'response' of type ProductCompositionFullSearchResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureProducts
  .exposureBatchSearchProductCompositionByCichemId({
    body: { cichemIds: ["CICHEM000206011", "CICHEM000204495"] },
  })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ProductCompositionFullSearchResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ProductCompositionBatchRequest](src/models/product-composition-batch-request.ts)</code> | Batch lookup request by cichem_id values |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureProducts.exposureBatchSearchProductCompositionByCichemId(request)`

- **OnSuccess**: <code>[ProductCompositionFullSearchResponse](src/models/product-composition-full-search-response.ts)</code>
- **OnError**: throws <code>[ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdError](src/resources/exposure-products.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureProducts.exposureBatchSearchProductCompositionByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ProductCompositionFullSearchResponse, ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdError&gt;</code>, with `result.value` of type <code>[ProductCompositionFullSearchResponse](src/models/product-composition-full-search-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListProductCategory(request?: ExposureProducts.ExposureListProductCategoryRequest, options?: RequestOptions): ApiPromise&lt;ProductCategoryListResponse, ExposureProducts.ExposureListProductCategoryError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full product category records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureProducts.exposureListProductCategory();
  // TODO: Handle 'response' of type ProductCategoryListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureProducts.ExposureListProductCategoryError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureProducts.exposureListProductCategory().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ProductCategoryListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureProducts.exposureListProductCategory(request)`

- **OnSuccess**: <code>[ProductCategoryListResponse](src/models/product-category-list-response.ts)</code>
- **OnError**: throws <code>[ExposureProducts.ExposureListProductCategoryError](src/resources/exposure-products.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureProducts.exposureListProductCategory(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ProductCategoryListResponse, ExposureProducts.ExposureListProductCategoryError&gt;</code>, with `result.value` of type <code>[ProductCategoryListResponse](src/models/product-category-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureListProductComposition(request?: ExposureProducts.ExposureListProductCompositionRequest, options?: RequestOptions): ApiPromise&lt;ProductCompositionListResponse, ExposureProducts.ExposureListProductCompositionError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full product composition records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureProducts.exposureListProductComposition();
  // TODO: Handle 'response' of type ProductCompositionListResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureProducts.ExposureListProductCompositionError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureProducts.exposureListProductComposition().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ProductCompositionListResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit?</code> | <code>number</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: 1000 |
| <code>nextCursor?</code> | <code>string</code> | Opaque cursor returned by the preceding page |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureProducts.exposureListProductComposition(request)`

- **OnSuccess**: <code>[ProductCompositionListResponse](src/models/product-composition-list-response.ts)</code>
- **OnError**: throws <code>[ExposureProducts.ExposureListProductCompositionError](src/resources/exposure-products.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureProducts.exposureListProductComposition(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ProductCompositionListResponse, ExposureProducts.ExposureListProductCompositionError&gt;</code>, with `result.value` of type <code>[ProductCompositionListResponse](src/models/product-composition-list-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchProductCategoryByCichemId(request: ExposureProducts.ExposureSearchProductCategoryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ProductCategoryResponse, ExposureProducts.ExposureSearchProductCategoryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns product categories for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureProducts.exposureSearchProductCategoryByCichemId({
    cichemId: "CICHEM-12345",
  });
  // TODO: Handle 'response' of type ProductCategoryResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureProducts.ExposureSearchProductCategoryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureProducts
  .exposureSearchProductCategoryByCichemId({ cichemId: "CICHEM-12345" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ProductCategoryResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Registry of Chemicals Identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureProducts.exposureSearchProductCategoryByCichemId(request)`

- **OnSuccess**: <code>[ProductCategoryResponse](src/models/product-category-response.ts)</code>
- **OnError**: throws <code>[ExposureProducts.ExposureSearchProductCategoryByCichemIdError](src/resources/exposure-products.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureProducts.exposureSearchProductCategoryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ProductCategoryResponse, ExposureProducts.ExposureSearchProductCategoryByCichemIdError&gt;</code>, with `result.value` of type <code>[ProductCategoryResponse](src/models/product-category-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>exposureSearchProductCompositionByCichemId(request: ExposureProducts.ExposureSearchProductCompositionByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;ProductCompositionResponse, ExposureProducts.ExposureSearchProductCompositionByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns product compositions for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureProducts.exposureSearchProductCompositionByCichemId({
    cichemId: "CICHEM-12345",
  });
  // TODO: Handle 'response' of type ProductCompositionResponse
} catch (err) {
  // TODO: Handle 'err' of type ExposureProducts.ExposureSearchProductCompositionByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureProducts
  .exposureSearchProductCompositionByCichemId({ cichemId: "CICHEM-12345" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ProductCompositionResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Registry of Chemicals Identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureProducts.exposureSearchProductCompositionByCichemId(request)`

- **OnSuccess**: <code>[ProductCompositionResponse](src/models/product-composition-response.ts)</code>
- **OnError**: throws <code>[ExposureProducts.ExposureSearchProductCompositionByCichemIdError](src/resources/exposure-products.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureProducts.exposureSearchProductCompositionByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ProductCompositionResponse, ExposureProducts.ExposureSearchProductCompositionByCichemIdError&gt;</code>, with `result.value` of type <code>[ProductCompositionResponse](src/models/product-composition-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureUseSummary

> Source: [ExposureUseSummary](src/resources/exposure-use-summary.ts)

<details>
<summary><code>exposureSearchUseSummaryByCichemId(request: ExposureUseSummary.ExposureSearchUseSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise&lt;UseSummaryResponse[], ExposureUseSummary.ExposureSearchUseSummaryByCichemIdError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns an executive summary of exposure-use data for a given Chemical Insights Registry of Chemicals Identifier.
The summary includes aggregated counts across multiple data sources:
- Product Use Categories
- CDR Consumer Categories
- CDR NAICS Codes
- Products
- Reported Functions
- Predicted Functions (probability > 0.9)
- List Presence Keywords

Results are ordered by display_order for consistent UI presentation.


</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.exposureUseSummary.exposureSearchUseSummaryByCichemId({
    cichemId: "CICHEM000225292",
  });
  // TODO: Handle 'response' of type UseSummaryResponse[]
} catch (err) {
  // TODO: Handle 'err' of type ExposureUseSummary.ExposureSearchUseSummaryByCichemIdError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.exposureUseSummary
  .exposureSearchUseSummaryByCichemId({ cichemId: "CICHEM000225292" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type UseSummaryResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichemId</code> | <code>string</code> | Chemical Insights Registry of Chemicals Identifier |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.exposureUseSummary.exposureSearchUseSummaryByCichemId(request)`

- **OnSuccess**: <code>[UseSummaryResponse](src/models/use-summary-response.ts)[]</code>
- **OnError**: throws <code>[ExposureUseSummary.ExposureSearchUseSummaryByCichemIdError](src/resources/exposure-use-summary.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.exposureUseSummary.exposureSearchUseSummaryByCichemId(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;UseSummaryResponse[], ExposureUseSummary.ExposureSearchUseSummaryByCichemIdError&gt;</code>, with `result.value` of type <code>[UseSummaryResponse](src/models/use-summary-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## PlatformUiConfig

> Source: [PlatformUiConfig](src/resources/platform-ui-config.ts)

<details>
<summary><code>createColumns(request: PlatformUiConfig.CreateColumnsRequest, options?: RequestOptions): ApiPromise&lt;GridColumnCreatedResponse[], PlatformUiConfig.CreateColumnsError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Creates column definitions in ui.ui_grid_column for the given grid. Accepts a non-empty array of column definitions. All columns are validated before any are inserted (all-or-nothing). fieldName, displayOrder, and rowGroupIndex must be unique within the submitted array and across existing columns.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.platformUiConfig.createColumns({ gridKey: "study-results", body: [{}] });
  // TODO: Handle 'response' of type GridColumnCreatedResponse[]
} catch (err) {
  // TODO: Handle 'err' of type PlatformUiConfig.CreateColumnsError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.platformUiConfig
  .createColumns({ gridKey: "study-results", body: [{}] })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type GridColumnCreatedResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>gridKey</code> | <code>string</code> | Unique logical identifier for the parent grid. |
| <code>body</code> | <code>[GridColumnConfigRequest](src/models/grid-column-config-request.ts)[]</code> | Non-empty array of column definitions to create. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.platformUiConfig.createColumns(request)`

- **OnSuccess**: <code>[GridColumnCreatedResponse](src/models/grid-column-created-response.ts)[]</code>
- **OnError**: throws <code>[PlatformUiConfig.CreateColumnsError](src/resources/platform-ui-config.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.platformUiConfig.createColumns(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;GridColumnCreatedResponse[], PlatformUiConfig.CreateColumnsError&gt;</code>, with `result.value` of type <code>[GridColumnCreatedResponse](src/models/grid-column-created-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>createGrid(request: PlatformUiConfig.CreateGridRequest, options?: RequestOptions): ApiPromise&lt;GridConfigResponse, PlatformUiConfig.CreateGridError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Creates a new grid record in ui.ui_grid. Returns the created grid with an empty columns list.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.platformUiConfig.createGrid({ body: {} });
  // TODO: Handle 'response' of type GridConfigResponse
} catch (err) {
  // TODO: Handle 'err' of type PlatformUiConfig.CreateGridError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.platformUiConfig.createGrid({ body: {} }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type GridConfigResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[GridConfigRequest](src/models/grid-config-request.ts)</code> | Grid configuration to create. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.platformUiConfig.createGrid(request)`

- **OnSuccess**: <code>[GridConfigResponse](src/models/grid-config-response.ts)</code>
- **OnError**: throws <code>[PlatformUiConfig.CreateGridError](src/resources/platform-ui-config.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.platformUiConfig.createGrid(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;GridConfigResponse, PlatformUiConfig.CreateGridError&gt;</code>, with `result.value` of type <code>[GridConfigResponse](src/models/grid-config-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>getAllHelpContent(options?: RequestOptions): ApiPromise&lt;HelpContentResponse[], PlatformUiConfig.GetAllHelpContentError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all help content records from ui.ui_help_content, ordered by lookup_key. The frontend loads this at startup and resolves tooltip or panel help by lookupKey. Returns an empty array when no records are configured.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.platformUiConfig.getAllHelpContent();
  // TODO: Handle 'response' of type HelpContentResponse[]
} catch (err) {
  // TODO: Handle 'err' of type PlatformUiConfig.GetAllHelpContentError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.platformUiConfig.getAllHelpContent().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type HelpContentResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.platformUiConfig.getAllHelpContent()`

- **OnSuccess**: <code>[HelpContentResponse](src/models/help-content-response.ts)[]</code>
- **OnError**: throws <code>[PlatformUiConfig.GetAllHelpContentError](src/resources/platform-ui-config.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.platformUiConfig.getAllHelpContent().asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;HelpContentResponse[], PlatformUiConfig.GetAllHelpContentError&gt;</code>, with `result.value` of type <code>[HelpContentResponse](src/models/help-content-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>getAllLinkSpecs(options?: RequestOptions): ApiPromise&lt;LinkSpecResponse[], PlatformUiConfig.GetAllLinkSpecsError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all active link specifications from ui.ui_link_spec, ordered by link_key. Only rows where is_active = true are returned. The frontend loads this at startup and resolves link behavior by linkKey. Returns an empty array when no active records are configured.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.platformUiConfig.getAllLinkSpecs();
  // TODO: Handle 'response' of type LinkSpecResponse[]
} catch (err) {
  // TODO: Handle 'err' of type PlatformUiConfig.GetAllLinkSpecsError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.platformUiConfig.getAllLinkSpecs().asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type LinkSpecResponse[]
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.platformUiConfig.getAllLinkSpecs()`

- **OnSuccess**: <code>[LinkSpecResponse](src/models/link-spec-response.ts)[]</code>
- **OnError**: throws <code>[PlatformUiConfig.GetAllLinkSpecsError](src/resources/platform-ui-config.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.platformUiConfig.getAllLinkSpecs().asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;LinkSpecResponse[], PlatformUiConfig.GetAllLinkSpecsError&gt;</code>, with `result.value` of type <code>[LinkSpecResponse](src/models/link-spec-response.ts)[]</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>getByGridKey(request: PlatformUiConfig.GetByGridKeyRequest, options?: RequestOptions): ApiPromise&lt;GridConfigResponse, PlatformUiConfig.GetByGridKeyError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns the grid configuration including ordered active column definitions for the given unique grid key. Only active grids and active columns are returned. Columns are ordered by display order. When detailGridKey is set, the detail grid is loaded and included one level deep.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.platformUiConfig.getByGridKey({ gridKey: "traditional-toxicity-results" });
  // TODO: Handle 'response' of type GridConfigResponse
} catch (err) {
  // TODO: Handle 'err' of type PlatformUiConfig.GetByGridKeyError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.platformUiConfig
  .getByGridKey({ gridKey: "traditional-toxicity-results" })
  .asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type GridConfigResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>gridKey</code> | <code>string</code> | Unique logical identifier for the grid (ui_grid.grid_key). |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.platformUiConfig.getByGridKey(request)`

- **OnSuccess**: <code>[GridConfigResponse](src/models/grid-config-response.ts)</code>
- **OnError**: throws <code>[PlatformUiConfig.GetByGridKeyError](src/resources/platform-ui-config.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.platformUiConfig.getByGridKey(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;GridConfigResponse, PlatformUiConfig.GetByGridKeyError&gt;</code>, with `result.value` of type <code>[GridConfigResponse](src/models/grid-config-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

## PlatformApiKeys

> Source: [PlatformApiKeys](src/resources/platform-api-keys.ts)

<details>
<summary><code>requestApiKey(request: PlatformApiKeys.RequestApiKeyRequest, options?: RequestOptions): ApiPromise&lt;ApiKeyRequestResponse, PlatformApiKeys.RequestApiKeyError&gt;</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Records a request in ci_api.api_keys with status submitted. An administrator reviews the request and approves it. The key is never returned by this endpoint. Only one request is accepted per email address. This endpoint does not require an API key.

</dd>
</dl>

### Direct Usage

<dl>
<dd>

```ts
try {
  const response = await client.platformApiKeys.requestApiKey({ body: {} });
  // TODO: Handle 'response' of type ApiKeyRequestResponse
} catch (err) {
  // TODO: Handle 'err' of type PlatformApiKeys.RequestApiKeyError, discriminated with 'err.payload.kind'
}
```

</dd>
</dl>

### Usage as ApiResult

<dl>
<dd>

```ts
const result = await client.platformApiKeys.requestApiKey({ body: {} }).asApiResult();
// TODO: Use 'result.status' and 'result.headers' to read the raw response status and headers
if (result.ok) {
  // TODO: Use 'result.value' of type ApiKeyRequestResponse
} else {
  // TODO: Handle 'result', discriminated with 'result.payload.kind'
}
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ApiKeyRequest](src/models/api-key-request.ts)</code> | Requester details. |

</dd>
</dl>

### Response

<dl>
<dd>

**Direct**: `await client.platformApiKeys.requestApiKey(request)`

- **OnSuccess**: <code>[ApiKeyRequestResponse](src/models/api-key-request-response.ts)</code>
- **OnError**: throws <code>[PlatformApiKeys.RequestApiKeyError](src/resources/platform-api-keys.ts)</code>, with `err.payload` discriminated on `kind`

**As ApiResult**: `await client.platformApiKeys.requestApiKey(request).asApiResult()`

- **OnSuccess**: <code>[ApiResult](src/core/api-promise.ts)&lt;ApiKeyRequestResponse, PlatformApiKeys.RequestApiKeyError&gt;</code>, with `result.value` of type <code>[ApiKeyRequestResponse](src/models/api-key-request-response.ts)</code>
- **OnError**: `result.payload` discriminated on `kind`, with `result.message`

**Thrown**: <code>[ChemicalInsightsApiError](src/core/errors.ts)</code> on any operational failure — a caller abort and a programmer error stay outside the family and reach you raw

</dd>
</dl>

</dd>
</dl>

</details>

