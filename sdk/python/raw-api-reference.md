# Raw Reference

**Raw** endpoints, reached through `with_raw_response`, return `ApiResult[T, E]` and never raise for an API error. For the parsed endpoints, see [API Reference](api-reference.md).

> Source: [ChemicalInsightsApiClient](chemical_insights_api/client.py)

## ChemicalCollections

> Source: [ChemicalCollections](chemical_insights_api/apis/chemical_collections.py)

<details>
<summary><code>def chemical_batch_search_collection_by_id(body: ChemicalCollectionByIdRequest | ChemicalCollectionByIdRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns one collection by the public collection identifier stored in collection_id from the request body. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_collections.with_raw_response.chemical_batch_search_collection_by_id(
    ChemicalCollectionByIdRequest()
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalCollectionFullResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalBatchSearchCollectionByIdErrorBody
```

**Async**

```python
result = await async_client.chemical_collections.with_raw_response.chemical_batch_search_collection_by_id(
    ChemicalCollectionByIdRequest()
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalCollectionFullResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalBatchSearchCollectionByIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ChemicalCollectionByIdRequest](chemical_insights_api/models/chemical_collection_by_id_request.py) \| [ChemicalCollectionByIdRequestDict](chemical_insights_api/models/chemical_collection_by_id_request.py)</code> | By-id search request using the public collection_id value. |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ChemicalCollectionFullResponse](chemical_insights_api/models/chemical_collection_full_response.py), [ChemicalBatchSearchCollectionByIdErrorBody](chemical_insights_api/errors/chemical_batch_search_collection_by_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ChemicalCollectionFullResponse](chemical_insights_api/models/chemical_collection_full_response.py)</code> -- Lookup result. Returns 200 with an empty body if no record exists for the id.

**On `Failure`**: `error` is <code>[ChemicalBatchSearchCollectionByIdErrorBody](chemical_insights_api/errors/chemical_batch_search_collection_by_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_batch_search_collection_by_name(body: ChemicalCollectionByNameRequest | ChemicalCollectionByNameRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByNameErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns one collection by name from request body. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_collections.with_raw_response.chemical_batch_search_collection_by_name(
    ChemicalCollectionByNameRequest()
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalCollectionFullResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalBatchSearchCollectionByNameErrorBody
```

**Async**

```python
result = await async_client.chemical_collections.with_raw_response.chemical_batch_search_collection_by_name(
    ChemicalCollectionByNameRequest()
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalCollectionFullResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalBatchSearchCollectionByNameErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ChemicalCollectionByNameRequest](chemical_insights_api/models/chemical_collection_by_name_request.py) \| [ChemicalCollectionByNameRequestDict](chemical_insights_api/models/chemical_collection_by_name_request.py)</code> | By-name search request. |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ChemicalCollectionFullResponse](chemical_insights_api/models/chemical_collection_full_response.py), [ChemicalBatchSearchCollectionByNameErrorBody](chemical_insights_api/errors/chemical_batch_search_collection_by_name_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ChemicalCollectionFullResponse](chemical_insights_api/models/chemical_collection_full_response.py)</code> -- Lookup result. Returns 200 with an empty body if no record exists for the name.

**On `Failure`**: `error` is <code>[ChemicalBatchSearchCollectionByNameErrorBody](chemical_insights_api/errors/chemical_batch_search_collection_by_name_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_batch_search_collection_chemical_by_collection_groups(body: CollectionChemicalIntegrateRequest | CollectionChemicalIntegrateRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[CollectionChemicalIntegrateResponse], ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns chemicals from the union of collection ids within each group and the intersection across groups. Supports up to three groups and five collection ids per group. Empty groups are ignored; zero effective groups and no matches return an empty array.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_collections.with_raw_response.chemical_batch_search_collection_chemical_by_collection_groups(
    CollectionChemicalIntegrateRequest(collections=[[1, 2, 5], [6, 7, 2], [1, 5, 9, 10]])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[CollectionChemicalIntegrateResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody
```

**Async**

```python
result = await async_client.chemical_collections.with_raw_response.chemical_batch_search_collection_chemical_by_collection_groups(
    CollectionChemicalIntegrateRequest(collections=[[1, 2, 5], [6, 7, 2], [1, 5, 9, 10]])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[CollectionChemicalIntegrateResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[CollectionChemicalIntegrateRequest](chemical_insights_api/models/collection_chemical_integrate_request.py) \| [CollectionChemicalIntegrateRequestDict](chemical_insights_api/models/collection_chemical_integrate_request.py)</code> | Collection groups. Collection ids are unioned within each group and the resulting groups are intersected. |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[CollectionChemicalIntegrateResponse](chemical_insights_api/models/collection_chemical_integrate_response.py)&#93;, [ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody](chemical_insights_api/errors/chemical_batch_search_collection_chemical_by_collection_groups_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[CollectionChemicalIntegrateResponse](chemical_insights_api/models/collection_chemical_integrate_response.py)&#93;</code> -- Matching chemical identity rows. Returns an empty array when no effective groups or no rows match.

**On `Failure`**: `error` is <code>[ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody](chemical_insights_api/errors/chemical_batch_search_collection_chemical_by_collection_groups_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_get_collection_by_id(id_: int, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ChemicalCollectionFullResponse, ChemicalGetCollectionByIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns one collection by the public collection identifier stored in collection_id. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_collections.with_raw_response.chemical_get_collection_by_id(101)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalCollectionFullResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalGetCollectionByIdErrorBody
```

**Async**

```python
result = await async_client.chemical_collections.with_raw_response.chemical_get_collection_by_id(101)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalCollectionFullResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalGetCollectionByIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>id_</code> | <code>int</code> | Public collection identifier backed by the collection_id column |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ChemicalCollectionFullResponse](chemical_insights_api/models/chemical_collection_full_response.py), [ChemicalGetCollectionByIdErrorBody](chemical_insights_api/errors/chemical_get_collection_by_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ChemicalCollectionFullResponse](chemical_insights_api/models/chemical_collection_full_response.py)</code> -- Lookup result. Returns 200 with an empty body if no record exists for the id.

**On `Failure`**: `error` is <code>[ChemicalGetCollectionByIdErrorBody](chemical_insights_api/errors/chemical_get_collection_by_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_list_collection(*, projection: CollectionCatalogProjectionOrStr | None = None, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ChemicalCollectionsResponse, ChemicalListCollectionErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Individual collection responses expose the table primary key as id and collection_id as collectionId. Without projection, returns a keyset page ordered by internal id, with total equal to the page size. This replaces the former default unpaginated array; use projection=full for the previous behavior. Traversal is not a snapshot. page, size and sort are not supported on the paginated branch. With an explicit projection, returns the existing unpaginated projection array; pagination parameters are ignored. Aggregate histogram projections are summaries and do not expose collection identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_collections.with_raw_response.chemical_list_collection(
    projection=CollectionCatalogProjection.FULL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalCollectionsResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalListCollectionErrorBody
```

**Async**

```python
result = await async_client.chemical_collections.with_raw_response.chemical_list_collection(
    projection=CollectionCatalogProjection.FULL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalCollectionsResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalListCollectionErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection</code> | <code>[CollectionCatalogProjectionOrStr](chemical_insights_api/models/enums/collection_catalog_projection.py) \| None</code> | Case-insensitive response projection. Allowed values: standard, full, cipher-chm-cols-histo, cipher-chm-cols, cipher-exp-cols, cipher-exp-cols-histo, cipher-exp-thmb, cipher-hzd-cols-histo, cipher-hzd-cols, cipher-hzd-thmb, cipher-tk-cols-histo, cipher-tk-cols, cipher-tk-thmb.<br>**Default**: <code>None</code> |
| <code>limit</code> | <code>int \| None</code> | List branch only: maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | List branch only: opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ChemicalCollectionsResponse](chemical_insights_api/models/unions/chemical_collections_response.py), [ChemicalListCollectionErrorBody](chemical_insights_api/errors/chemical_list_collection_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ChemicalCollectionsResponse](chemical_insights_api/models/unions/chemical_collections_response.py)</code> -- Paginated object without projection, or unpaginated array with projection.

**On `Failure`**: `error` is <code>[ChemicalListCollectionErrorBody](chemical_insights_api/errors/chemical_list_collection_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_list_collection_chemical(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CollectionChemicalListResponse, ChemicalListCollectionChemicalErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns link records ordered by internal id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_collections.with_raw_response.chemical_list_collection_chemical()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CollectionChemicalListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalListCollectionChemicalErrorBody
```

**Async**

```python
result = await async_client.chemical_collections.with_raw_response.chemical_list_collection_chemical()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CollectionChemicalListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalListCollectionChemicalErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CollectionChemicalListResponse](chemical_insights_api/models/collection_chemical_list_response.py), [ChemicalListCollectionChemicalErrorBody](chemical_insights_api/errors/chemical_list_collection_chemical_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CollectionChemicalListResponse](chemical_insights_api/models/collection_chemical_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ChemicalListCollectionChemicalErrorBody](chemical_insights_api/errors/chemical_list_collection_chemical_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_search_collection_by_name(name: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ChemicalCollectionFullResponse, ChemicalSearchCollectionByNameErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns one collection by name. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_collections.with_raw_response.chemical_search_collection_by_name("Priority Pollutants")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalCollectionFullResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchCollectionByNameErrorBody
```

**Async**

```python
result = await async_client.chemical_collections.with_raw_response.chemical_search_collection_by_name(
    "Priority Pollutants"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalCollectionFullResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchCollectionByNameErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>name</code> | <code>str</code> | Collection name |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ChemicalCollectionFullResponse](chemical_insights_api/models/chemical_collection_full_response.py), [ChemicalSearchCollectionByNameErrorBody](chemical_insights_api/errors/chemical_search_collection_by_name_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ChemicalCollectionFullResponse](chemical_insights_api/models/chemical_collection_full_response.py)</code> -- Lookup result. Returns 200 with an empty body if no record exists for the name.

**On `Failure`**: `error` is <code>[ChemicalSearchCollectionByNameErrorBody](chemical_insights_api/errors/chemical_search_collection_by_name_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_search_collection_chemical_by_cichem_id(cichem_id: str, *, projection: CollectionChemicalByCichemProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[CollectionChemicalByCichemResponse], ChemicalSearchCollectionChemicalByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all link rows for a cichem id. Projection controls response shape: full (link row columns), chemicaldetails (link row columns plus chemical details fields), cipher-chm-cols/cipher-exp-cols/cipher-hzd-cols/cipher-tk-cols (Chemistry/Exposure/Hazard/TK-cipher collections containing the chemical with domain-type tag names aggregated into collectionTypes), or cipher-chm-cols-histo/cipher-exp-cols-histo/cipher-hzd-cols-histo/cipher-tk-cols-histo (histogram of domain tag names across the corresponding cipher collections containing the chemical, plus an Unspecified bucket for collections with no domain tag).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_collections.with_raw_response.chemical_search_collection_chemical_by_cichem_id(
    "DTXCID7021", projection=CollectionChemicalByCichemProjection.CHEMICALDETAILS
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[CollectionChemicalByCichemResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchCollectionChemicalByCichemIdErrorBody
```

**Async**

```python
result = await async_client.chemical_collections.with_raw_response.chemical_search_collection_chemical_by_cichem_id(
    "DTXCID7021", projection=CollectionChemicalByCichemProjection.CHEMICALDETAILS
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[CollectionChemicalByCichemResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchCollectionChemicalByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical cichem id |
| <code>projection</code> | <code>[CollectionChemicalByCichemProjectionOrStr](chemical_insights_api/models/enums/collection_chemical_by_cichem_projection.py) \| None</code> | Case-insensitive response projection. Allowed values: full, chemicaldetails, cipher-chm-cols, cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols, cipher-hzd-cols-histo, cipher-tk-cols, cipher-tk-cols-histo.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[CollectionChemicalByCichemResponse](chemical_insights_api/models/unions/collection_chemical_by_cichem_response.py)&#93;, [ChemicalSearchCollectionChemicalByCichemIdErrorBody](chemical_insights_api/errors/chemical_search_collection_chemical_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[CollectionChemicalByCichemResponse](chemical_insights_api/models/unions/collection_chemical_by_cichem_response.py)&#93;</code> -- Lookup result. Returns 200 with an empty array when no rows match.

**On `Failure`**: `error` is <code>[ChemicalSearchCollectionChemicalByCichemIdErrorBody](chemical_insights_api/errors/chemical_search_collection_chemical_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_search_collection_chemical_by_collection_id(collection_id: int, *, projection: CollectionChemicalByCollectionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[CollectionChemicalByCollectionResponse], ChemicalSearchCollectionChemicalByCollectionIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all link rows for a collection id. Projection controls response shape: full (link row columns) or chemicaldetails (link row columns plus chemical identifier fields).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_collections.with_raw_response.chemical_search_collection_chemical_by_collection_id(
    1, projection=CollectionChemicalByCollectionProjection.FULL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[CollectionChemicalByCollectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchCollectionChemicalByCollectionIdErrorBody
```

**Async**

```python
result = await async_client.chemical_collections.with_raw_response.chemical_search_collection_chemical_by_collection_id(
    1, projection=CollectionChemicalByCollectionProjection.FULL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[CollectionChemicalByCollectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchCollectionChemicalByCollectionIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>collection_id</code> | <code>int</code> | Collection id |
| <code>projection</code> | <code>[CollectionChemicalByCollectionProjectionOrStr](chemical_insights_api/models/enums/collection_chemical_by_collection_projection.py) \| None</code> | Case-insensitive response projection. Allowed values: full, chemicaldetails.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[CollectionChemicalByCollectionResponse](chemical_insights_api/models/unions/collection_chemical_by_collection_response.py)&#93;, [ChemicalSearchCollectionChemicalByCollectionIdErrorBody](chemical_insights_api/errors/chemical_search_collection_chemical_by_collection_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[CollectionChemicalByCollectionResponse](chemical_insights_api/models/unions/collection_chemical_by_collection_response.py)&#93;</code> -- Lookup result. Returns 200 with an empty array when no rows match.

**On `Failure`**: `error` is <code>[ChemicalSearchCollectionChemicalByCollectionIdErrorBody](chemical_insights_api/errors/chemical_search_collection_chemical_by_collection_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalDetails

> Source: [ChemicalDetails](chemical_insights_api/apis/chemical_details.py)

<details>
<summary><code>def chemical_batch_search_detail_by_cichem_id(body: ChemicalDetailByCichemIdBatchRequest | ChemicalDetailByCichemIdBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ChemicalDetailLookupResponse, ChemicalBatchSearchDetailByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Send a `POST` request.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_details.with_raw_response.chemical_batch_search_detail_by_cichem_id(
    ChemicalDetailByCichemIdBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalDetailLookupResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalBatchSearchDetailByCichemIdErrorBody
```

**Async**

```python
result = await async_client.chemical_details.with_raw_response.chemical_batch_search_detail_by_cichem_id(
    ChemicalDetailByCichemIdBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalDetailLookupResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalBatchSearchDetailByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ChemicalDetailByCichemIdBatchRequest](chemical_insights_api/models/chemical_detail_by_cichem_id_batch_request.py) \| [ChemicalDetailByCichemIdBatchRequestDict](chemical_insights_api/models/chemical_detail_by_cichem_id_batch_request.py)</code> | Batch lookup request by cichem_id |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ChemicalDetailLookupResponse](chemical_insights_api/models/chemical_detail_lookup_response.py), [ChemicalBatchSearchDetailByCichemIdErrorBody](chemical_insights_api/errors/chemical_batch_search_detail_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ChemicalDetailLookupResponse](chemical_insights_api/models/chemical_detail_lookup_response.py)</code> -- Lookup result wrapper with data, total and suggestions.

**On `Failure`**: `error` is <code>[ChemicalBatchSearchDetailByCichemIdErrorBody](chemical_insights_api/errors/chemical_batch_search_detail_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_list_detail(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ChemicalDetailListResponse, ChemicalListDetailErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_details.with_raw_response.chemical_list_detail()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalDetailListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalListDetailErrorBody
```

**Async**

```python
result = await async_client.chemical_details.with_raw_response.chemical_list_detail()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalDetailListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalListDetailErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ChemicalDetailListResponse](chemical_insights_api/models/chemical_detail_list_response.py), [ChemicalListDetailErrorBody](chemical_insights_api/errors/chemical_list_detail_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ChemicalDetailListResponse](chemical_insights_api/models/chemical_detail_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ChemicalListDetailErrorBody](chemical_insights_api/errors/chemical_list_detail_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_search_detail_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ChemicalDetailLookupResponse, ChemicalSearchDetailByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Send a `GET` request.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_details.with_raw_response.chemical_search_detail_by_cichem_id("CICHEM000201822")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalDetailLookupResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchDetailByCichemIdErrorBody
```

**Async**

```python
result = await async_client.chemical_details.with_raw_response.chemical_search_detail_by_cichem_id("CICHEM000201822")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalDetailLookupResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchDetailByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical cichem id |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ChemicalDetailLookupResponse](chemical_insights_api/models/chemical_detail_lookup_response.py), [ChemicalSearchDetailByCichemIdErrorBody](chemical_insights_api/errors/chemical_search_detail_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ChemicalDetailLookupResponse](chemical_insights_api/models/chemical_detail_lookup_response.py)</code> -- Lookup result wrapper with data, total and suggestions.

**On `Failure`**: `error` is <code>[ChemicalSearchDetailByCichemIdErrorBody](chemical_insights_api/errors/chemical_search_detail_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalIdentifiers

> Source: [ChemicalIdentifiers](chemical_insights_api/apis/chemical_identifiers.py)

<details>
<summary><code>def chemical_search_identifier_by_cichem_id(cichem_id: str, *, projection: ChemicalIdentifierProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[ChemicalIdentifierResponse], ChemicalSearchIdentifierByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns identifier rows for a cichem id. Projection values are case-insensitive: full (all columns), header (typeName, typeDescription, value, url; displayInHeaderLinks=true; sorted by typeSortOrder), synonyms (typeName, typeDescription, value, url; displayInSynonymsList=true; sorted by value).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_identifiers.with_raw_response.chemical_search_identifier_by_cichem_id(
    "CICHEM-001", projection=ChemicalIdentifierProjection.FULL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ChemicalIdentifierResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchIdentifierByCichemIdErrorBody
```

**Async**

```python
result = await async_client.chemical_identifiers.with_raw_response.chemical_search_identifier_by_cichem_id(
    "CICHEM-001", projection=ChemicalIdentifierProjection.FULL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ChemicalIdentifierResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchIdentifierByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical cichem id |
| <code>projection</code> | <code>[ChemicalIdentifierProjectionOrStr](chemical_insights_api/models/enums/chemical_identifier_projection.py) \| None</code> | Case-insensitive response projection. Allowed values: full, header, synonyms.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[ChemicalIdentifierResponse](chemical_insights_api/models/unions/chemical_identifier_response.py)&#93;, [ChemicalSearchIdentifierByCichemIdErrorBody](chemical_insights_api/errors/chemical_search_identifier_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[ChemicalIdentifierResponse](chemical_insights_api/models/unions/chemical_identifier_response.py)&#93;</code> -- Lookup result. Returns 200 with an empty array when no rows match.

**On `Failure`**: `error` is <code>[ChemicalSearchIdentifierByCichemIdErrorBody](chemical_insights_api/errors/chemical_search_identifier_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalImage

> Source: [ChemicalImage](chemical_insights_api/apis/chemical_image.py)

<details>
<summary><code>def chemical_get_image_by_cichem_id(cichem_id: str, *, type_: ImageTypeOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[FileResponse, ChemicalGetImageByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns a PNG or SVG image of the chemical structure rendered from the SMILES string for the given cichem_id.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_image.with_raw_response.chemical_get_image_by_cichem_id("CICHEM000201822", type_=ImageType.PNG)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type FileResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalGetImageByCichemIdErrorBody
```

**Async**

```python
result = await async_client.chemical_image.with_raw_response.chemical_get_image_by_cichem_id(
    "CICHEM000201822", type_=ImageType.PNG
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AsyncFileResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalGetImageByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Chemical id |
| <code>type_</code> | <code>[ImageTypeOrStr](chemical_insights_api/models/enums/image_type.py) \| None</code> | Case-insensitive image type. Allowed values: png, svg.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;FileResponse, [ChemicalGetImageByCichemIdErrorBody](chemical_insights_api/errors/chemical_get_image_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>FileResponse</code>, its body not yet read -- Chemical structure image

**On `Failure`**: `error` is <code>[ChemicalGetImageByCichemIdErrorBody](chemical_insights_api/errors/chemical_get_image_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 404, 422, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalProperties

> Source: [ChemicalProperties](chemical_insights_api/apis/chemical_properties.py)

<details>
<summary><code>def chemical_list_property(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ChemicalPropertyListResponse, ChemicalListPropertyErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns raw records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_properties.with_raw_response.chemical_list_property()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalPropertyListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalListPropertyErrorBody
```

**Async**

```python
result = await async_client.chemical_properties.with_raw_response.chemical_list_property()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalPropertyListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalListPropertyErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ChemicalPropertyListResponse](chemical_insights_api/models/chemical_property_list_response.py), [ChemicalListPropertyErrorBody](chemical_insights_api/errors/chemical_list_property_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ChemicalPropertyListResponse](chemical_insights_api/models/chemical_property_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ChemicalListPropertyErrorBody](chemical_insights_api/errors/chemical_list_property_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_search_property_by_cichem_id(cichem_id: str, *, projection: ChemicalPropertiesProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[ChemicalPropertyProjectionResponse], ChemicalSearchPropertyByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns the raw property records for the cichem_id when no projection is supplied. If projection=cipher-chem-props, returns grouped aggregate rows for each property name. Empty list when no records are found.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_properties.with_raw_response.chemical_search_property_by_cichem_id(
    "CICHEM000201822", projection=ChemicalPropertiesProjection.CIPHER_CHEM_PROPS
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ChemicalPropertyProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchPropertyByCichemIdErrorBody
```

**Async**

```python
result = await async_client.chemical_properties.with_raw_response.chemical_search_property_by_cichem_id(
    "CICHEM000201822", projection=ChemicalPropertiesProjection.CIPHER_CHEM_PROPS
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ChemicalPropertyProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchPropertyByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical identifier (cichem_id) |
| <code>projection</code> | <code>[ChemicalPropertiesProjectionOrStr](chemical_insights_api/models/enums/chemical_properties_projection.py) \| None</code> | Case-insensitive optional projection. Allowed value: cipher-chem-props. If omitted, the raw rows are returned.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[ChemicalPropertyProjectionResponse](chemical_insights_api/models/unions/chemical_property_projection_response.py)&#93;, [ChemicalSearchPropertyByCichemIdErrorBody](chemical_insights_api/errors/chemical_search_property_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[ChemicalPropertyProjectionResponse](chemical_insights_api/models/unions/chemical_property_projection_response.py)&#93;</code> -- Raw records or grouped aggregate response for the given cichem_id.

**On `Failure`**: `error` is <code>[ChemicalSearchPropertyByCichemIdErrorBody](chemical_insights_api/errors/chemical_search_property_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalReferenceData

> Source: [ChemicalReferenceData](chemical_insights_api/apis/chemical_reference_data.py)

<details>
<summary><code>def chemical_list_identifier_type(*, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[IdentifierTypeResponse], ChemicalListIdentifierTypeErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all records from mv_identifier_types ordered by id ascending.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_reference_data.with_raw_response.chemical_list_identifier_type()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IdentifierTypeResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalListIdentifierTypeErrorBody
```

**Async**

```python
result = await async_client.chemical_reference_data.with_raw_response.chemical_list_identifier_type()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IdentifierTypeResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalListIdentifierTypeErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[IdentifierTypeResponse](chemical_insights_api/models/identifier_type_response.py)&#93;, [ChemicalListIdentifierTypeErrorBody](chemical_insights_api/errors/chemical_list_identifier_type_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[IdentifierTypeResponse](chemical_insights_api/models/identifier_type_response.py)&#93;</code> -- Lookup result. Returns 200 with an empty array when no rows exist.

**On `Failure`**: `error` is <code>[ChemicalListIdentifierTypeErrorBody](chemical_insights_api/errors/chemical_list_identifier_type_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_list_qc_level(*, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[QcLevelResponse], ChemicalListQcLevelErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all records from mv_qc_levels ordered by weight ascending, then id ascending.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_reference_data.with_raw_response.chemical_list_qc_level()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[QcLevelResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalListQcLevelErrorBody
```

**Async**

```python
result = await async_client.chemical_reference_data.with_raw_response.chemical_list_qc_level()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[QcLevelResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalListQcLevelErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[QcLevelResponse](chemical_insights_api/models/qc_level_response.py)&#93;, [ChemicalListQcLevelErrorBody](chemical_insights_api/errors/chemical_list_qc_level_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[QcLevelResponse](chemical_insights_api/models/qc_level_response.py)&#93;</code> -- Successful response. Returns 200 with empty array when no rows exist.

**On `Failure`**: `error` is <code>[ChemicalListQcLevelErrorBody](chemical_insights_api/errors/chemical_list_qc_level_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalSearch

> Source: [ChemicalSearch](chemical_insights_api/apis/chemical_search.py)

<details>
<summary><code>def chemical_batch_search_chemical_by_equal(body: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[ChemicalBatchSearchResponse], ChemicalBatchSearchChemicalByEqualErrorBody]</code></summary>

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

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_search.with_raw_response.chemical_batch_search_chemical_by_equal(
    "water\noxidane\n50000\nno-such-chemical"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ChemicalBatchSearchResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalBatchSearchChemicalByEqualErrorBody
```

**Async**

```python
result = await async_client.chemical_search.with_raw_response.chemical_batch_search_chemical_by_equal(
    "water\noxidane\n50000\nno-such-chemical"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ChemicalBatchSearchResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalBatchSearchChemicalByEqualErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>str</code> | One complete search term per line; UTF-8 plain text |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[ChemicalBatchSearchResponse](chemical_insights_api/models/chemical_batch_search_response.py)&#93;, [ChemicalBatchSearchChemicalByEqualErrorBody](chemical_insights_api/errors/chemical_batch_search_chemical_by_equal_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[ChemicalBatchSearchResponse](chemical_insights_api/models/chemical_batch_search_response.py)&#93;</code> -- Flat array of matches, duplicates and no-match rows

**On `Failure`**: `error` is <code>[ChemicalBatchSearchChemicalByEqualErrorBody](chemical_insights_api/errors/chemical_batch_search_chemical_by_equal_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_search_chemical_by_contain(word: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByContainErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and returns rows whose modified value contains the normalized word.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_search.with_raw_response.chemical_search_chemical_by_contain("chloride")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalSearchStandardSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchChemicalByContainErrorBody
```

**Async**

```python
result = await async_client.chemical_search.with_raw_response.chemical_search_chemical_by_contain("chloride")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalSearchStandardSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchChemicalByContainErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>word</code> | <code>str</code> | Search word |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ChemicalSearchStandardSearchResponse](chemical_insights_api/models/chemical_search_standard_search_response.py), [ChemicalSearchChemicalByContainErrorBody](chemical_insights_api/errors/chemical_search_chemical_by_contain_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ChemicalSearchStandardSearchResponse](chemical_insights_api/models/chemical_search_standard_search_response.py)</code> -- Search result wrapper with data, total and suggestions.

**On `Failure`**: `error` is <code>[ChemicalSearchChemicalByContainErrorBody](chemical_insights_api/errors/chemical_search_chemical_by_contain_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_search_chemical_by_equal(word: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByEqualErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and returns rows whose modified value exactly matches the normalized word.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_search.with_raw_response.chemical_search_chemical_by_equal("50-00-0")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalSearchStandardSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchChemicalByEqualErrorBody
```

**Async**

```python
result = await async_client.chemical_search.with_raw_response.chemical_search_chemical_by_equal("50-00-0")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalSearchStandardSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchChemicalByEqualErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>word</code> | <code>str</code> | Search word |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ChemicalSearchStandardSearchResponse](chemical_insights_api/models/chemical_search_standard_search_response.py), [ChemicalSearchChemicalByEqualErrorBody](chemical_insights_api/errors/chemical_search_chemical_by_equal_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ChemicalSearchStandardSearchResponse](chemical_insights_api/models/chemical_search_standard_search_response.py)</code> -- Search result wrapper with data, total and suggestions.

**On `Failure`**: `error` is <code>[ChemicalSearchChemicalByEqualErrorBody](chemical_insights_api/errors/chemical_search_chemical_by_equal_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def chemical_search_chemical_by_start_with(word: str, *, top: int | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByStartWithErrorBody]</code></summary>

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

### Usage

<dl>
<dd>

**Sync**

```python
result = client.chemical_search.with_raw_response.chemical_search_chemical_by_start_with("water", top=100)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalSearchStandardSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchChemicalByStartWithErrorBody
```

**Async**

```python
result = await async_client.chemical_search.with_raw_response.chemical_search_chemical_by_start_with("water", top=100)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ChemicalSearchStandardSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ChemicalSearchChemicalByStartWithErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>word</code> | <code>str</code> | Search word: name, synonym, CASRN, EC number, InChIKey, CI chemical/compound id, DTXSID/DTXCID or a prefix of these. Max 255 characters. |
| <code>top</code> | <code>int \| None</code> | Maximum number of records to return. Allowed range: 1..500 (configurable). Default: 100.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ChemicalSearchStandardSearchResponse](chemical_insights_api/models/chemical_search_standard_search_response.py), [ChemicalSearchChemicalByStartWithErrorBody](chemical_insights_api/errors/chemical_search_chemical_by_start_with_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ChemicalSearchStandardSearchResponse](chemical_insights_api/models/chemical_search_standard_search_response.py)</code> -- Search result wrapper with data, total, suggestions and messages.

**On `Failure`**: `error` is <code>[ChemicalSearchChemicalByStartWithErrorBody](chemical_insights_api/errors/chemical_search_chemical_by_start_with_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureCdrConsumer

> Source: [ExposureCdrConsumer](chemical_insights_api/apis/exposure_cdr_consumer.py)

<details>
<summary><code>def exposure_batch_search_cdr_consumer_data_by_cichem_id(body: CdrConsumerDataBatchRequest | CdrConsumerDataBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CdrConsumerDataFullSearchResponse, ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns CDR consumer data records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cdr_consumer.with_raw_response.exposure_batch_search_cdr_consumer_data_by_cichem_id(
    CdrConsumerDataBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrConsumerDataFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_cdr_consumer.with_raw_response.exposure_batch_search_cdr_consumer_data_by_cichem_id(
    CdrConsumerDataBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrConsumerDataFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[CdrConsumerDataBatchRequest](chemical_insights_api/models/cdr_consumer_data_batch_request.py) \| [CdrConsumerDataBatchRequestDict](chemical_insights_api/models/cdr_consumer_data_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CdrConsumerDataFullSearchResponse](chemical_insights_api/models/cdr_consumer_data_full_search_response.py), [ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_cdr_consumer_data_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CdrConsumerDataFullSearchResponse](chemical_insights_api/models/cdr_consumer_data_full_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_cdr_consumer_data_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_batch_search_cdr_consumer_summary_by_cichem_id(body: CdrConsumerSummaryBatchRequest | CdrConsumerSummaryBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CdrConsumerSummaryFullSearchResponse, ExposureBatchSearchCdrConsumerSummaryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns CDR consumer summary records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cdr_consumer.with_raw_response.exposure_batch_search_cdr_consumer_summary_by_cichem_id(
    CdrConsumerSummaryBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrConsumerSummaryFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchCdrConsumerSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_cdr_consumer.with_raw_response.exposure_batch_search_cdr_consumer_summary_by_cichem_id(
    CdrConsumerSummaryBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrConsumerSummaryFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchCdrConsumerSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[CdrConsumerSummaryBatchRequest](chemical_insights_api/models/cdr_consumer_summary_batch_request.py) \| [CdrConsumerSummaryBatchRequestDict](chemical_insights_api/models/cdr_consumer_summary_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CdrConsumerSummaryFullSearchResponse](chemical_insights_api/models/cdr_consumer_summary_full_search_response.py), [ExposureBatchSearchCdrConsumerSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_cdr_consumer_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CdrConsumerSummaryFullSearchResponse](chemical_insights_api/models/cdr_consumer_summary_full_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[ExposureBatchSearchCdrConsumerSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_cdr_consumer_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_cdr_consumer_data(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CdrConsumerDataListResponse, ExposureListCdrConsumerDataErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full CDR consumer data records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cdr_consumer.with_raw_response.exposure_list_cdr_consumer_data()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrConsumerDataListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListCdrConsumerDataErrorBody
```

**Async**

```python
result = await async_client.exposure_cdr_consumer.with_raw_response.exposure_list_cdr_consumer_data()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrConsumerDataListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListCdrConsumerDataErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CdrConsumerDataListResponse](chemical_insights_api/models/cdr_consumer_data_list_response.py), [ExposureListCdrConsumerDataErrorBody](chemical_insights_api/errors/exposure_list_cdr_consumer_data_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CdrConsumerDataListResponse](chemical_insights_api/models/cdr_consumer_data_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListCdrConsumerDataErrorBody](chemical_insights_api/errors/exposure_list_cdr_consumer_data_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_cdr_consumer_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CdrConsumerSummaryListResponse, ExposureListCdrConsumerSummaryErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full CDR consumer summary records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cdr_consumer.with_raw_response.exposure_list_cdr_consumer_summary()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrConsumerSummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListCdrConsumerSummaryErrorBody
```

**Async**

```python
result = await async_client.exposure_cdr_consumer.with_raw_response.exposure_list_cdr_consumer_summary()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrConsumerSummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListCdrConsumerSummaryErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CdrConsumerSummaryListResponse](chemical_insights_api/models/cdr_consumer_summary_list_response.py), [ExposureListCdrConsumerSummaryErrorBody](chemical_insights_api/errors/exposure_list_cdr_consumer_summary_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CdrConsumerSummaryListResponse](chemical_insights_api/models/cdr_consumer_summary_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListCdrConsumerSummaryErrorBody](chemical_insights_api/errors/exposure_list_cdr_consumer_summary_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_cdr_consumer_data_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CdrConsumerDataResponse, ExposureSearchCdrConsumerDataByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns CDR consumer and commercial use data for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cdr_consumer.with_raw_response.exposure_search_cdr_consumer_data_by_cichem_id("CICHEM-12345")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrConsumerDataResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchCdrConsumerDataByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_cdr_consumer.with_raw_response.exposure_search_cdr_consumer_data_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrConsumerDataResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchCdrConsumerDataByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Registry of Chemicals Identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CdrConsumerDataResponse](chemical_insights_api/models/cdr_consumer_data_response.py), [ExposureSearchCdrConsumerDataByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_cdr_consumer_data_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CdrConsumerDataResponse](chemical_insights_api/models/cdr_consumer_data_response.py)</code> -- Search results. Returns 200 with empty data array if no records exist for the CIChem ID.

**On `Failure`**: `error` is <code>[ExposureSearchCdrConsumerDataByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_cdr_consumer_data_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_cdr_consumer_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CdrConsumerSummaryResponse, ExposureSearchCdrConsumerSummaryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns summary of commercial or consumer use categories for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cdr_consumer.with_raw_response.exposure_search_cdr_consumer_summary_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrConsumerSummaryResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchCdrConsumerSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_cdr_consumer.with_raw_response.exposure_search_cdr_consumer_summary_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrConsumerSummaryResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchCdrConsumerSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Registry of Chemicals Identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CdrConsumerSummaryResponse](chemical_insights_api/models/cdr_consumer_summary_response.py), [ExposureSearchCdrConsumerSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_cdr_consumer_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CdrConsumerSummaryResponse](chemical_insights_api/models/cdr_consumer_summary_response.py)</code> -- Search results. Returns 200 with empty data array if no records exist for the CIChem ID.

**On `Failure`**: `error` is <code>[ExposureSearchCdrConsumerSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_cdr_consumer_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureCdrIndustrial

> Source: [ExposureCdrIndustrial](chemical_insights_api/apis/exposure_cdr_industrial.py)

<details>
<summary><code>def exposure_batch_search_cdr_industrial_data_by_cichem_id(body: CdrIndustrialDataBatchRequest | CdrIndustrialDataBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CdrIndustrialDataFullSearchResponse, ExposureBatchSearchCdrIndustrialDataByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns CDR industrial data records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cdr_industrial.with_raw_response.exposure_batch_search_cdr_industrial_data_by_cichem_id(
    CdrIndustrialDataBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrIndustrialDataFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchCdrIndustrialDataByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_cdr_industrial.with_raw_response.exposure_batch_search_cdr_industrial_data_by_cichem_id(
    CdrIndustrialDataBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrIndustrialDataFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchCdrIndustrialDataByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[CdrIndustrialDataBatchRequest](chemical_insights_api/models/cdr_industrial_data_batch_request.py) \| [CdrIndustrialDataBatchRequestDict](chemical_insights_api/models/cdr_industrial_data_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CdrIndustrialDataFullSearchResponse](chemical_insights_api/models/cdr_industrial_data_full_search_response.py), [ExposureBatchSearchCdrIndustrialDataByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_cdr_industrial_data_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CdrIndustrialDataFullSearchResponse](chemical_insights_api/models/cdr_industrial_data_full_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[ExposureBatchSearchCdrIndustrialDataByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_cdr_industrial_data_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_batch_search_cdr_industrial_summary_by_cichem_id(body: CdrIndustrialSummaryBatchRequest | CdrIndustrialSummaryBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CdrIndustrialSummaryFullSearchResponse, ExposureBatchSearchCdrIndustrialSummaryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns CDR industrial summary records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cdr_industrial.with_raw_response.exposure_batch_search_cdr_industrial_summary_by_cichem_id(
    CdrIndustrialSummaryBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrIndustrialSummaryFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchCdrIndustrialSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_cdr_industrial.with_raw_response.exposure_batch_search_cdr_industrial_summary_by_cichem_id(
    CdrIndustrialSummaryBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrIndustrialSummaryFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchCdrIndustrialSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[CdrIndustrialSummaryBatchRequest](chemical_insights_api/models/cdr_industrial_summary_batch_request.py) \| [CdrIndustrialSummaryBatchRequestDict](chemical_insights_api/models/cdr_industrial_summary_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CdrIndustrialSummaryFullSearchResponse](chemical_insights_api/models/cdr_industrial_summary_full_search_response.py), [ExposureBatchSearchCdrIndustrialSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_cdr_industrial_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CdrIndustrialSummaryFullSearchResponse](chemical_insights_api/models/cdr_industrial_summary_full_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[ExposureBatchSearchCdrIndustrialSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_cdr_industrial_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_cdr_industrial_data(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CdrIndustrialDataListResponse, ExposureListCdrIndustrialDataErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full CDR industrial data records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cdr_industrial.with_raw_response.exposure_list_cdr_industrial_data()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrIndustrialDataListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListCdrIndustrialDataErrorBody
```

**Async**

```python
result = await async_client.exposure_cdr_industrial.with_raw_response.exposure_list_cdr_industrial_data()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrIndustrialDataListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListCdrIndustrialDataErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CdrIndustrialDataListResponse](chemical_insights_api/models/cdr_industrial_data_list_response.py), [ExposureListCdrIndustrialDataErrorBody](chemical_insights_api/errors/exposure_list_cdr_industrial_data_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CdrIndustrialDataListResponse](chemical_insights_api/models/cdr_industrial_data_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListCdrIndustrialDataErrorBody](chemical_insights_api/errors/exposure_list_cdr_industrial_data_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_cdr_industrial_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CdrIndustrialSummaryListResponse, ExposureListCdrIndustrialSummaryErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full CDR industrial summary records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cdr_industrial.with_raw_response.exposure_list_cdr_industrial_summary()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrIndustrialSummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListCdrIndustrialSummaryErrorBody
```

**Async**

```python
result = await async_client.exposure_cdr_industrial.with_raw_response.exposure_list_cdr_industrial_summary()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrIndustrialSummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListCdrIndustrialSummaryErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CdrIndustrialSummaryListResponse](chemical_insights_api/models/cdr_industrial_summary_list_response.py), [ExposureListCdrIndustrialSummaryErrorBody](chemical_insights_api/errors/exposure_list_cdr_industrial_summary_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CdrIndustrialSummaryListResponse](chemical_insights_api/models/cdr_industrial_summary_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListCdrIndustrialSummaryErrorBody](chemical_insights_api/errors/exposure_list_cdr_industrial_summary_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_cdr_industrial_data_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CdrIndustrialDataResponse, ExposureSearchCdrIndustrialDataByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns CDR industrial use data for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cdr_industrial.with_raw_response.exposure_search_cdr_industrial_data_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrIndustrialDataResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchCdrIndustrialDataByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_cdr_industrial.with_raw_response.exposure_search_cdr_industrial_data_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrIndustrialDataResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchCdrIndustrialDataByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Registry of Chemicals Identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CdrIndustrialDataResponse](chemical_insights_api/models/cdr_industrial_data_response.py), [ExposureSearchCdrIndustrialDataByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_cdr_industrial_data_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CdrIndustrialDataResponse](chemical_insights_api/models/cdr_industrial_data_response.py)</code> -- Search results. Returns 200 with empty list if no records exist for the CIChem ID.

**On `Failure`**: `error` is <code>[ExposureSearchCdrIndustrialDataByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_cdr_industrial_data_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_cdr_industrial_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CdrIndustrialSummaryResponse, ExposureSearchCdrIndustrialSummaryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns summary of industrial use NAICS categories for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cdr_industrial.with_raw_response.exposure_search_cdr_industrial_summary_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrIndustrialSummaryResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchCdrIndustrialSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_cdr_industrial.with_raw_response.exposure_search_cdr_industrial_summary_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CdrIndustrialSummaryResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchCdrIndustrialSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Registry of Chemicals Identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CdrIndustrialSummaryResponse](chemical_insights_api/models/cdr_industrial_summary_response.py), [ExposureSearchCdrIndustrialSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_cdr_industrial_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CdrIndustrialSummaryResponse](chemical_insights_api/models/cdr_industrial_summary_response.py)</code> -- Search results. Returns 200 with empty array if no records exist for the CIChem ID.

**On `Failure`**: `error` is <code>[ExposureSearchCdrIndustrialSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_cdr_industrial_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureCache

> Source: [ExposureCache](chemical_insights_api/apis/exposure_cache.py)

<details>
<summary><code>def get_exposure_cache_statuses(*, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[CacheStatusResponse], GetExposureCacheStatusesErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns the list of exposure cache names, statuses, and last successful refresh timestamps.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cache.with_raw_response.get_exposure_cache_statuses()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[CacheStatusResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type GetExposureCacheStatusesErrorBody
```

**Async**

```python
result = await async_client.exposure_cache.with_raw_response.get_exposure_cache_statuses()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[CacheStatusResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type GetExposureCacheStatusesErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[CacheStatusResponse](chemical_insights_api/models/cache_status_response.py)&#93;, [GetExposureCacheStatusesErrorBody](chemical_insights_api/errors/get_exposure_cache_statuses_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[CacheStatusResponse](chemical_insights_api/models/cache_status_response.py)&#93;</code> -- Exposure cache status list.

**On `Failure`**: `error` is <code>[GetExposureCacheStatusesErrorBody](chemical_insights_api/errors/get_exposure_cache_statuses_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def get_exposure_card_snapshot(*, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[ExposureCardResponse], GetExposureCardSnapshotErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns the current exposure card cache snapshot with per-source cichemCount and global totalCount values. During refresh the endpoint returns an empty array.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_cache.with_raw_response.get_exposure_card_snapshot()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ExposureCardResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type GetExposureCardSnapshotErrorBody
```

**Async**

```python
result = await async_client.exposure_cache.with_raw_response.get_exposure_card_snapshot()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ExposureCardResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type GetExposureCardSnapshotErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[ExposureCardResponse](chemical_insights_api/models/exposure_card_response.py)&#93;, [GetExposureCardSnapshotErrorBody](chemical_insights_api/errors/get_exposure_card_snapshot_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[ExposureCardResponse](chemical_insights_api/models/exposure_card_response.py)&#93;</code> -- Exposure card snapshot. Returns an empty array while the cache is loading or not yet ready.

**On `Failure`**: `error` is <code>[GetExposureCardSnapshotErrorBody](chemical_insights_api/errors/get_exposure_card_snapshot_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureEmission

> Source: [ExposureEmission](chemical_insights_api/apis/exposure_emission.py)

<details>
<summary><code>def exposure_batch_search_emission_by_cichem_id(body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict, *, projection: EmissionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[EmissionProjectionResponse], ExposureBatchSearchEmissionByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns emission records for multiple chemical IDs. Supports projection selection through the projection query parameter (default detail).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_emission.with_raw_response.exposure_batch_search_emission_by_cichem_id(
    EmissionCichemIdBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=EmissionProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[EmissionProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchEmissionByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_emission.with_raw_response.exposure_batch_search_emission_by_cichem_id(
    EmissionCichemIdBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=EmissionProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[EmissionProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchEmissionByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[EmissionCichemIdBatchRequest](chemical_insights_api/models/emission_cichem_id_batch_request.py) \| [EmissionCichemIdBatchRequestDict](chemical_insights_api/models/emission_cichem_id_batch_request.py)</code> | Batch request with chemical IDs |
| <code>projection</code> | <code>[EmissionProjectionOrStr](chemical_insights_api/models/enums/emission_projection.py) \| None</code> | Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[EmissionProjectionResponse](chemical_insights_api/models/unions/emission_projection_response.py)&#93;, [ExposureBatchSearchEmissionByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_emission_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[EmissionProjectionResponse](chemical_insights_api/models/unions/emission_projection_response.py)&#93;</code> -- Successful response. Returns empty array when no results found.

**On `Failure`**: `error` is <code>[ExposureBatchSearchEmissionByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_emission_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_batch_search_predicted_emission_by_cichem_id(body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict, *, projection: EmissionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[PredictedEmissionProjectionResponse], ExposureBatchSearchPredictedEmissionByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns predicted emission records for multiple chemical IDs. Supports projection selection through the projection query parameter (default detail).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_emission.with_raw_response.exposure_batch_search_predicted_emission_by_cichem_id(
    EmissionCichemIdBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=EmissionProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[PredictedEmissionProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchPredictedEmissionByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_emission.with_raw_response.exposure_batch_search_predicted_emission_by_cichem_id(
    EmissionCichemIdBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=EmissionProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[PredictedEmissionProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchPredictedEmissionByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[EmissionCichemIdBatchRequest](chemical_insights_api/models/emission_cichem_id_batch_request.py) \| [EmissionCichemIdBatchRequestDict](chemical_insights_api/models/emission_cichem_id_batch_request.py)</code> | Batch request with chemical IDs |
| <code>projection</code> | <code>[EmissionProjectionOrStr](chemical_insights_api/models/enums/emission_projection.py) \| None</code> | Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[PredictedEmissionProjectionResponse](chemical_insights_api/models/unions/predicted_emission_projection_response.py)&#93;, [ExposureBatchSearchPredictedEmissionByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_predicted_emission_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[PredictedEmissionProjectionResponse](chemical_insights_api/models/unions/predicted_emission_projection_response.py)&#93;</code> -- Successful response. Returns empty array when no results found.

**On `Failure`**: `error` is <code>[ExposureBatchSearchPredictedEmissionByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_predicted_emission_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_batch_search_production_use_by_cichem_id(body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict, *, projection: ProductionUseProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[ProductionUseProjectionResponse], ExposureBatchSearchProductionUseByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns production and use volume records for multiple chemical IDs. Supports projection selection through the projection query parameter (default detail).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_emission.with_raw_response.exposure_batch_search_production_use_by_cichem_id(
    EmissionCichemIdBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=ProductionUseProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ProductionUseProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchProductionUseByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_emission.with_raw_response.exposure_batch_search_production_use_by_cichem_id(
    EmissionCichemIdBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=ProductionUseProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ProductionUseProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchProductionUseByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[EmissionCichemIdBatchRequest](chemical_insights_api/models/emission_cichem_id_batch_request.py) \| [EmissionCichemIdBatchRequestDict](chemical_insights_api/models/emission_cichem_id_batch_request.py)</code> | Batch request with chemical IDs |
| <code>projection</code> | <code>[ProductionUseProjectionOrStr](chemical_insights_api/models/enums/production_use_projection.py) \| None</code> | Case-insensitive response projection. Values: detail (default), cipher-emission-summary, cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[ProductionUseProjectionResponse](chemical_insights_api/models/unions/production_use_projection_response.py)&#93;, [ExposureBatchSearchProductionUseByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_production_use_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[ProductionUseProjectionResponse](chemical_insights_api/models/unions/production_use_projection_response.py)&#93;</code> -- Successful response. Returns empty array when no results found.

**On `Failure`**: `error` is <code>[ExposureBatchSearchProductionUseByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_production_use_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_emission(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[EmissionListResponse, ExposureListEmissionErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full emission records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_emission.with_raw_response.exposure_list_emission()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type EmissionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListEmissionErrorBody
```

**Async**

```python
result = await async_client.exposure_emission.with_raw_response.exposure_list_emission()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type EmissionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListEmissionErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[EmissionListResponse](chemical_insights_api/models/emission_list_response.py), [ExposureListEmissionErrorBody](chemical_insights_api/errors/exposure_list_emission_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[EmissionListResponse](chemical_insights_api/models/emission_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListEmissionErrorBody](chemical_insights_api/errors/exposure_list_emission_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_predicted_emission(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[PredictedEmissionListResponse, ExposureListPredictedEmissionErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full predicted emission records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_emission.with_raw_response.exposure_list_predicted_emission()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type PredictedEmissionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListPredictedEmissionErrorBody
```

**Async**

```python
result = await async_client.exposure_emission.with_raw_response.exposure_list_predicted_emission()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type PredictedEmissionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListPredictedEmissionErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[PredictedEmissionListResponse](chemical_insights_api/models/predicted_emission_list_response.py), [ExposureListPredictedEmissionErrorBody](chemical_insights_api/errors/exposure_list_predicted_emission_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[PredictedEmissionListResponse](chemical_insights_api/models/predicted_emission_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListPredictedEmissionErrorBody](chemical_insights_api/errors/exposure_list_predicted_emission_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_production_use(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ProductionUseListResponse, ExposureListProductionUseErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full production use records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_emission.with_raw_response.exposure_list_production_use()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductionUseListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListProductionUseErrorBody
```

**Async**

```python
result = await async_client.exposure_emission.with_raw_response.exposure_list_production_use()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductionUseListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListProductionUseErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ProductionUseListResponse](chemical_insights_api/models/production_use_list_response.py), [ExposureListProductionUseErrorBody](chemical_insights_api/errors/exposure_list_production_use_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ProductionUseListResponse](chemical_insights_api/models/production_use_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListProductionUseErrorBody](chemical_insights_api/errors/exposure_list_production_use_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_emission_by_cichem_id(cichem_id: str, *, projection: EmissionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[EmissionProjectionResponse], ExposureSearchEmissionByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns emission records for the given chemical ID. Supports optional projection parameter to control response detail level (default detail).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_emission.with_raw_response.exposure_search_emission_by_cichem_id(
    "DTXCID...", projection=EmissionProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[EmissionProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchEmissionByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_emission.with_raw_response.exposure_search_emission_by_cichem_id(
    "DTXCID...", projection=EmissionProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[EmissionProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchEmissionByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical identifier |
| <code>projection</code> | <code>[EmissionProjectionOrStr](chemical_insights_api/models/enums/emission_projection.py) \| None</code> | Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[EmissionProjectionResponse](chemical_insights_api/models/unions/emission_projection_response.py)&#93;, [ExposureSearchEmissionByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_emission_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[EmissionProjectionResponse](chemical_insights_api/models/unions/emission_projection_response.py)&#93;</code> -- Successful response. Returns empty array when no results found.

**On `Failure`**: `error` is <code>[ExposureSearchEmissionByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_emission_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_predicted_emission_by_cichem_id(cichem_id: str, *, projection: EmissionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[EmissionProjectionResponse], ExposureSearchPredictedEmissionByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns predicted emission records for the given chemical ID. Supports optional projection parameter to control response detail level.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_emission.with_raw_response.exposure_search_predicted_emission_by_cichem_id(
    "DTXCID...", projection=EmissionProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[EmissionProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchPredictedEmissionByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_emission.with_raw_response.exposure_search_predicted_emission_by_cichem_id(
    "DTXCID...", projection=EmissionProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[EmissionProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchPredictedEmissionByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical identifier |
| <code>projection</code> | <code>[EmissionProjectionOrStr](chemical_insights_api/models/enums/emission_projection.py) \| None</code> | Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[EmissionProjectionResponse](chemical_insights_api/models/unions/emission_projection_response.py)&#93;, [ExposureSearchPredictedEmissionByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_predicted_emission_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[EmissionProjectionResponse](chemical_insights_api/models/unions/emission_projection_response.py)&#93;</code> -- Successful response. Returns empty array when no results found.

**On `Failure`**: `error` is <code>[ExposureSearchPredictedEmissionByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_predicted_emission_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_production_use_by_cichem_id(cichem_id: str, *, projection: ProductionUseProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[ProductionUseProjectionResponse], ExposureSearchProductionUseByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns production and use volume records for the given chemical ID. Supports optional projection parameter to control response detail level.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_emission.with_raw_response.exposure_search_production_use_by_cichem_id(
    "DTXCID...", projection=ProductionUseProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ProductionUseProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchProductionUseByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_emission.with_raw_response.exposure_search_production_use_by_cichem_id(
    "DTXCID...", projection=ProductionUseProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ProductionUseProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchProductionUseByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical identifier |
| <code>projection</code> | <code>[ProductionUseProjectionOrStr](chemical_insights_api/models/enums/production_use_projection.py) \| None</code> | Case-insensitive response projection. Values: detail (default), cipher-emission-summary, cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[ProductionUseProjectionResponse](chemical_insights_api/models/unions/production_use_projection_response.py)&#93;, [ExposureSearchProductionUseByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_production_use_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[ProductionUseProjectionResponse](chemical_insights_api/models/unions/production_use_projection_response.py)&#93;</code> -- Successful response. Returns empty array when no results found.

**On `Failure`**: `error` is <code>[ExposureSearchProductionUseByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_production_use_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureFunctionalUse

> Source: [ExposureFunctionalUse](chemical_insights_api/apis/exposure_functional_use.py)

<details>
<summary><code>def exposure_batch_search_collected_functional_use_by_cichem_id(body: FunctionalUseBatchRequest | FunctionalUseBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[FunctionalUseFullSearchResponse, ExposureBatchSearchCollectedFunctionalUseByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns collected functional use data records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_functional_use.with_raw_response.exposure_batch_search_collected_functional_use_by_cichem_id(
    FunctionalUseBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type FunctionalUseFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchCollectedFunctionalUseByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_functional_use.with_raw_response.exposure_batch_search_collected_functional_use_by_cichem_id(
    FunctionalUseBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type FunctionalUseFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchCollectedFunctionalUseByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[FunctionalUseBatchRequest](chemical_insights_api/models/functional_use_batch_request.py) \| [FunctionalUseBatchRequestDict](chemical_insights_api/models/functional_use_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[FunctionalUseFullSearchResponse](chemical_insights_api/models/functional_use_full_search_response.py), [ExposureBatchSearchCollectedFunctionalUseByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_collected_functional_use_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[FunctionalUseFullSearchResponse](chemical_insights_api/models/functional_use_full_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[ExposureBatchSearchCollectedFunctionalUseByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_collected_functional_use_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_batch_search_predicted_functional_use_by_cichem_id(body: PredictedFunctionalUseBatchRequest | PredictedFunctionalUseBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[PredictedFunctionalUseFullSearchResponse, ExposureBatchSearchPredictedFunctionalUseByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns predicted functional use for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_functional_use.with_raw_response.exposure_batch_search_predicted_functional_use_by_cichem_id(
    PredictedFunctionalUseBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type PredictedFunctionalUseFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchPredictedFunctionalUseByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_functional_use.with_raw_response.exposure_batch_search_predicted_functional_use_by_cichem_id(
    PredictedFunctionalUseBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type PredictedFunctionalUseFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchPredictedFunctionalUseByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[PredictedFunctionalUseBatchRequest](chemical_insights_api/models/predicted_functional_use_batch_request.py) \| [PredictedFunctionalUseBatchRequestDict](chemical_insights_api/models/predicted_functional_use_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[PredictedFunctionalUseFullSearchResponse](chemical_insights_api/models/predicted_functional_use_full_search_response.py), [ExposureBatchSearchPredictedFunctionalUseByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_predicted_functional_use_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[PredictedFunctionalUseFullSearchResponse](chemical_insights_api/models/predicted_functional_use_full_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[ExposureBatchSearchPredictedFunctionalUseByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_predicted_functional_use_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_collected_functional_use(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[FunctionalUseListResponse, ExposureListCollectedFunctionalUseErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full collected functional use records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_functional_use.with_raw_response.exposure_list_collected_functional_use()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type FunctionalUseListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListCollectedFunctionalUseErrorBody
```

**Async**

```python
result = await async_client.exposure_functional_use.with_raw_response.exposure_list_collected_functional_use()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type FunctionalUseListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListCollectedFunctionalUseErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[FunctionalUseListResponse](chemical_insights_api/models/functional_use_list_response.py), [ExposureListCollectedFunctionalUseErrorBody](chemical_insights_api/errors/exposure_list_collected_functional_use_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[FunctionalUseListResponse](chemical_insights_api/models/functional_use_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListCollectedFunctionalUseErrorBody](chemical_insights_api/errors/exposure_list_collected_functional_use_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_predicted_functional_use(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[PredictedFunctionalUseListResponse, ExposureListPredictedFunctionalUseErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full predicted functional use records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_functional_use.with_raw_response.exposure_list_predicted_functional_use()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type PredictedFunctionalUseListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListPredictedFunctionalUseErrorBody
```

**Async**

```python
result = await async_client.exposure_functional_use.with_raw_response.exposure_list_predicted_functional_use()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type PredictedFunctionalUseListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListPredictedFunctionalUseErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[PredictedFunctionalUseListResponse](chemical_insights_api/models/predicted_functional_use_list_response.py), [ExposureListPredictedFunctionalUseErrorBody](chemical_insights_api/errors/exposure_list_predicted_functional_use_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[PredictedFunctionalUseListResponse](chemical_insights_api/models/predicted_functional_use_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListPredictedFunctionalUseErrorBody](chemical_insights_api/errors/exposure_list_predicted_functional_use_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_collected_functional_use_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[FunctionalUseResponse, ExposureSearchCollectedFunctionalUseByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns collected functional use data for a given Chemical Insights Chemical Identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_functional_use.with_raw_response.exposure_search_collected_functional_use_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type FunctionalUseResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchCollectedFunctionalUseByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_functional_use.with_raw_response.exposure_search_collected_functional_use_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type FunctionalUseResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchCollectedFunctionalUseByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Chemical Identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[FunctionalUseResponse](chemical_insights_api/models/functional_use_response.py), [ExposureSearchCollectedFunctionalUseByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_collected_functional_use_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[FunctionalUseResponse](chemical_insights_api/models/functional_use_response.py)</code> -- Search results. Returns 200 with empty array if no records exist for the CIChem ID.

**On `Failure`**: `error` is <code>[ExposureSearchCollectedFunctionalUseByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_collected_functional_use_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_predicted_functional_use_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[PredictedFunctionalUseResponse, ExposureSearchPredictedFunctionalUseByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns predicted functional use data for a given Chemical Insights Chemical Identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_functional_use.with_raw_response.exposure_search_predicted_functional_use_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type PredictedFunctionalUseResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchPredictedFunctionalUseByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_functional_use.with_raw_response.exposure_search_predicted_functional_use_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type PredictedFunctionalUseResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchPredictedFunctionalUseByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Chemical Identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[PredictedFunctionalUseResponse](chemical_insights_api/models/predicted_functional_use_response.py), [ExposureSearchPredictedFunctionalUseByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_predicted_functional_use_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[PredictedFunctionalUseResponse](chemical_insights_api/models/predicted_functional_use_response.py)</code> -- Search results. Returns 200 with empty array if no records exist for the CIChem ID.

**On `Failure`**: `error` is <code>[ExposureSearchPredictedFunctionalUseByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_predicted_functional_use_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureHttk

> Source: [ExposureHttk](chemical_insights_api/apis/exposure_httk.py)

<details>
<summary><code>def exposure_batch_search_httk_by_cichem_id(body: HttkBatchRequest | HttkBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HttkFullResponse], ExposureBatchSearchHttkByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns toxicokinetic parameters predicted using HTTK models, including chemical half-life and total clearance, for multiple Chemical Insights identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_httk.with_raw_response.exposure_batch_search_httk_by_cichem_id(
    HttkBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttkFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchHttkByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_httk.with_raw_response.exposure_batch_search_httk_by_cichem_id(
    HttkBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttkFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchHttkByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[HttkBatchRequest](chemical_insights_api/models/httk_batch_request.py) \| [HttkBatchRequestDict](chemical_insights_api/models/httk_batch_request.py)</code> | Batch search request with CiChem IDs |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HttkFullResponse](chemical_insights_api/models/httk_full_response.py)&#93;, [ExposureBatchSearchHttkByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_httk_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HttkFullResponse](chemical_insights_api/models/httk_full_response.py)&#93;</code> -- HTTK records found (may be empty array)

**On `Failure`**: `error` is <code>[ExposureBatchSearchHttkByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_httk_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_httk(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[HttkListResponse, ExposureListHttkErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full HTTK records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_httk.with_raw_response.exposure_list_httk()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type HttkListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListHttkErrorBody
```

**Async**

```python
result = await async_client.exposure_httk.with_raw_response.exposure_list_httk()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type HttkListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListHttkErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[HttkListResponse](chemical_insights_api/models/httk_list_response.py), [ExposureListHttkErrorBody](chemical_insights_api/errors/exposure_list_httk_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[HttkListResponse](chemical_insights_api/models/httk_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListHttkErrorBody](chemical_insights_api/errors/exposure_list_httk_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_httk_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HttkFullResponse], ExposureSearchHttkByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns toxicokinetic parameters predicted using HTTK models, including chemical half-life and total clearance, for a specific Chemical Insights identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_httk.with_raw_response.exposure_search_httk_by_cichem_id("CICHEM000255695")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttkFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchHttkByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_httk.with_raw_response.exposure_search_httk_by_cichem_id("CICHEM000255695")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttkFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchHttkByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Internal chemical identifier used by Chemical Insights. |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HttkFullResponse](chemical_insights_api/models/httk_full_response.py)&#93;, [ExposureSearchHttkByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_httk_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HttkFullResponse](chemical_insights_api/models/httk_full_response.py)&#93;</code> -- HTTK records found (may be empty array)

**On `Failure`**: `error` is <code>[ExposureSearchHttkByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_httk_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureIvive

> Source: [ExposureIvive](chemical_insights_api/apis/exposure_ivive.py)

<details>
<summary><code>def exposure_batch_search_ivive_by_cichem_id(body: IviveBatchRequest | IviveBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[IviveFullResponse], ExposureBatchSearchIviveByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns IVIVE factors predicted with HTTK for multiple Chemical Insights identifiers. These factors convert in vitro bioactive concentrations into administered equivalent doses.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_ivive.with_raw_response.exposure_batch_search_ivive_by_cichem_id(
    IviveBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IviveFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchIviveByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_ivive.with_raw_response.exposure_batch_search_ivive_by_cichem_id(
    IviveBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IviveFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchIviveByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[IviveBatchRequest](chemical_insights_api/models/ivive_batch_request.py) \| [IviveBatchRequestDict](chemical_insights_api/models/ivive_batch_request.py)</code> | Batch search request with CiChem IDs |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[IviveFullResponse](chemical_insights_api/models/ivive_full_response.py)&#93;, [ExposureBatchSearchIviveByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_ivive_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[IviveFullResponse](chemical_insights_api/models/ivive_full_response.py)&#93;</code> -- IVIVE records found (may be empty array)

**On `Failure`**: `error` is <code>[ExposureBatchSearchIviveByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_ivive_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_batch_search_ivive_chemical_by_cichem_id(body: IviveChemicalBatchRequest | IviveChemicalBatchRequestDict, *, projection: IviveChemicalProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[IviveChemicalProjectionResponse], ExposureBatchSearchIviveChemicalByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns physico-chemical property records matching the provided Chemical Insights identifiers. Supports detail (default) and cipher-ivive-chemicals projections, selected by the projection query parameter. The cipher-ivive-chemicals projection uses property-specific ordering. This dataset is intended to be replaced with the ROCprop API.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_ivive.with_raw_response.exposure_batch_search_ivive_chemical_by_cichem_id(
    IviveChemicalBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=IviveChemicalProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IviveChemicalProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchIviveChemicalByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_ivive.with_raw_response.exposure_batch_search_ivive_chemical_by_cichem_id(
    IviveChemicalBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=IviveChemicalProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IviveChemicalProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchIviveChemicalByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[IviveChemicalBatchRequest](chemical_insights_api/models/ivive_chemical_batch_request.py) \| [IviveChemicalBatchRequestDict](chemical_insights_api/models/ivive_chemical_batch_request.py)</code> | Batch search request with cichem_id values. The cipher-ivive-chemicals projection uses property-specific ordering. |
| <code>projection</code> | <code>[IviveChemicalProjectionOrStr](chemical_insights_api/models/enums/ivive_chemical_projection.py) \| None</code> | Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with display-formatted values). Case-insensitive. Default: detail.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[IviveChemicalProjectionResponse](chemical_insights_api/models/unions/ivive_chemical_projection_response.py)&#93;, [ExposureBatchSearchIviveChemicalByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_ivive_chemical_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[IviveChemicalProjectionResponse](chemical_insights_api/models/unions/ivive_chemical_projection_response.py)&#93;</code> -- IVIVE chemical records found (or empty array if none match)

**On `Failure`**: `error` is <code>[ExposureBatchSearchIviveChemicalByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_ivive_chemical_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_ivive(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[IviveListResponse, ExposureListIviveErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full IVIVE records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_ivive.with_raw_response.exposure_list_ivive()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IviveListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIviveErrorBody
```

**Async**

```python
result = await async_client.exposure_ivive.with_raw_response.exposure_list_ivive()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IviveListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIviveErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[IviveListResponse](chemical_insights_api/models/ivive_list_response.py), [ExposureListIviveErrorBody](chemical_insights_api/errors/exposure_list_ivive_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[IviveListResponse](chemical_insights_api/models/ivive_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListIviveErrorBody](chemical_insights_api/errors/exposure_list_ivive_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_ivive_chemical(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[IviveChemicalListResponse, ExposureListIviveChemicalErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full IVIVE chemical property records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_ivive.with_raw_response.exposure_list_ivive_chemical()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IviveChemicalListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIviveChemicalErrorBody
```

**Async**

```python
result = await async_client.exposure_ivive.with_raw_response.exposure_list_ivive_chemical()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IviveChemicalListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIviveChemicalErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[IviveChemicalListResponse](chemical_insights_api/models/ivive_chemical_list_response.py), [ExposureListIviveChemicalErrorBody](chemical_insights_api/errors/exposure_list_ivive_chemical_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[IviveChemicalListResponse](chemical_insights_api/models/ivive_chemical_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListIviveChemicalErrorBody](chemical_insights_api/errors/exposure_list_ivive_chemical_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_ivive_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[IviveFullResponse], ExposureSearchIviveByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns IVIVE factors predicted with HTTK for a specific Chemical Insights identifier. These factors convert in vitro bioactive concentrations into administered equivalent doses.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_ivive.with_raw_response.exposure_search_ivive_by_cichem_id("CICHEM000255695")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IviveFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIviveByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_ivive.with_raw_response.exposure_search_ivive_by_cichem_id("CICHEM000255695")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IviveFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIviveByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Internal chemical identifier used by Chemical Insights. |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[IviveFullResponse](chemical_insights_api/models/ivive_full_response.py)&#93;, [ExposureSearchIviveByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_ivive_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[IviveFullResponse](chemical_insights_api/models/ivive_full_response.py)&#93;</code> -- IVIVE records found (may be empty array)

**On `Failure`**: `error` is <code>[ExposureSearchIviveByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_ivive_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_ivive_chemical_by_cichem_id(cichem_id: str, *, projection: IviveChemicalProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[IviveChemicalProjectionResponse], ExposureSearchIviveChemicalByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns physico-chemical property records matching the specified Chemical Insights identifier. Supports detail (default) and cipher-ivive-chemicals projections. This dataset is intended to be replaced with the ROCprop API.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_ivive.with_raw_response.exposure_search_ivive_chemical_by_cichem_id(
    "CICHEM000255695", projection=IviveChemicalProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IviveChemicalProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIviveChemicalByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_ivive.with_raw_response.exposure_search_ivive_chemical_by_cichem_id(
    "CICHEM000255695", projection=IviveChemicalProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IviveChemicalProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIviveChemicalByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Internal chemical identifier used by Chemical Insights. |
| <code>projection</code> | <code>[IviveChemicalProjectionOrStr](chemical_insights_api/models/enums/ivive_chemical_projection.py) \| None</code> | Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with display-formatted values). Case-insensitive. Default: detail.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[IviveChemicalProjectionResponse](chemical_insights_api/models/unions/ivive_chemical_projection_response.py)&#93;, [ExposureSearchIviveChemicalByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_ivive_chemical_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[IviveChemicalProjectionResponse](chemical_insights_api/models/unions/ivive_chemical_projection_response.py)&#93;</code> -- IVIVE chemical records found (or empty array if none match)

**On `Failure`**: `error` is <code>[ExposureSearchIviveChemicalByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_ivive_chemical_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureIviveInVivo

> Source: [ExposureIviveInVivo](chemical_insights_api/apis/exposure_ivive_in_vivo.py)

<details>
<summary><code>def exposure_batch_search_ivive_in_vivo_by_cichem_id(body: IviveInVivoBatchRequest | IviveInVivoBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[IviveInVivoFullResponse], ExposureBatchSearchIviveInVivoByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for multiple Chemical Insights identifiers. Human data are used by default when available.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_ivive_in_vivo.with_raw_response.exposure_batch_search_ivive_in_vivo_by_cichem_id(
    IviveInVivoBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IviveInVivoFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchIviveInVivoByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_ivive_in_vivo.with_raw_response.exposure_batch_search_ivive_in_vivo_by_cichem_id(
    IviveInVivoBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IviveInVivoFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchIviveInVivoByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[IviveInVivoBatchRequest](chemical_insights_api/models/ivive_in_vivo_batch_request.py) \| [IviveInVivoBatchRequestDict](chemical_insights_api/models/ivive_in_vivo_batch_request.py)</code> | Batch search request with CiChem IDs |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[IviveInVivoFullResponse](chemical_insights_api/models/ivive_in_vivo_full_response.py)&#93;, [ExposureBatchSearchIviveInVivoByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_ivive_in_vivo_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[IviveInVivoFullResponse](chemical_insights_api/models/ivive_in_vivo_full_response.py)&#93;</code> -- In vivo records found (may be empty array)

**On `Failure`**: `error` is <code>[ExposureBatchSearchIviveInVivoByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_ivive_in_vivo_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_ivive_in_vivo(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[IviveInVivoListResponse, ExposureListIviveInVivoErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full in vivo records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_ivive_in_vivo.with_raw_response.exposure_list_ivive_in_vivo()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IviveInVivoListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIviveInVivoErrorBody
```

**Async**

```python
result = await async_client.exposure_ivive_in_vivo.with_raw_response.exposure_list_ivive_in_vivo()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IviveInVivoListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIviveInVivoErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[IviveInVivoListResponse](chemical_insights_api/models/ivive_in_vivo_list_response.py), [ExposureListIviveInVivoErrorBody](chemical_insights_api/errors/exposure_list_ivive_in_vivo_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[IviveInVivoListResponse](chemical_insights_api/models/ivive_in_vivo_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListIviveInVivoErrorBody](chemical_insights_api/errors/exposure_list_ivive_in_vivo_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_ivive_in_vivo_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[IviveInVivoFullResponse], ExposureSearchIviveInVivoByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for a specific Chemical Insights identifier. Human data are used by default when available.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_ivive_in_vivo.with_raw_response.exposure_search_ivive_in_vivo_by_cichem_id("CICHEM000255695")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IviveInVivoFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIviveInVivoByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_ivive_in_vivo.with_raw_response.exposure_search_ivive_in_vivo_by_cichem_id(
    "CICHEM000255695"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IviveInVivoFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIviveInVivoByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Internal chemical identifier used by Chemical Insights. |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[IviveInVivoFullResponse](chemical_insights_api/models/ivive_in_vivo_full_response.py)&#93;, [ExposureSearchIviveInVivoByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_ivive_in_vivo_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[IviveInVivoFullResponse](chemical_insights_api/models/ivive_in_vivo_full_response.py)&#93;</code> -- In vivo records found (may be empty array)

**On `Failure`**: `error` is <code>[ExposureSearchIviveInVivoByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_ivive_in_vivo_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureInVitroTk

> Source: [ExposureInVitroTk](chemical_insights_api/apis/exposure_in_vitro_tk.py)

<details>
<summary><code>def exposure_batch_search_in_vitro_tk_by_cichem_id(body: InVitroTkBatchRequest | InVitroTkBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[InVitroTkFullResponse], ExposureBatchSearchInVitroTkByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns in vitro measurements of toxicokinetic properties, including chemical-specific intrinsic hepatic clearance (Clint) and fraction unbound in plasma (fup), for multiple Chemical Insights identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_in_vitro_tk.with_raw_response.exposure_batch_search_in_vitro_tk_by_cichem_id(
    InVitroTkBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[InVitroTkFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchInVitroTkByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_in_vitro_tk.with_raw_response.exposure_batch_search_in_vitro_tk_by_cichem_id(
    InVitroTkBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[InVitroTkFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchInVitroTkByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[InVitroTkBatchRequest](chemical_insights_api/models/in_vitro_tk_batch_request.py) \| [InVitroTkBatchRequestDict](chemical_insights_api/models/in_vitro_tk_batch_request.py)</code> | Batch search request with CiChem IDs |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[InVitroTkFullResponse](chemical_insights_api/models/in_vitro_tk_full_response.py)&#93;, [ExposureBatchSearchInVitroTkByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_in_vitro_tk_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[InVitroTkFullResponse](chemical_insights_api/models/in_vitro_tk_full_response.py)&#93;</code> -- In vitro TK records found (may be empty array)

**On `Failure`**: `error` is <code>[ExposureBatchSearchInVitroTkByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_in_vitro_tk_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_in_vitro_tk(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[InVitroTkListResponse, ExposureListInVitroTkErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full in vitro TK records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_in_vitro_tk.with_raw_response.exposure_list_in_vitro_tk()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type InVitroTkListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListInVitroTkErrorBody
```

**Async**

```python
result = await async_client.exposure_in_vitro_tk.with_raw_response.exposure_list_in_vitro_tk()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type InVitroTkListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListInVitroTkErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[InVitroTkListResponse](chemical_insights_api/models/in_vitro_tk_list_response.py), [ExposureListInVitroTkErrorBody](chemical_insights_api/errors/exposure_list_in_vitro_tk_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[InVitroTkListResponse](chemical_insights_api/models/in_vitro_tk_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListInVitroTkErrorBody](chemical_insights_api/errors/exposure_list_in_vitro_tk_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_in_vitro_tk_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[InVitroTkFullResponse], ExposureSearchInVitroTkByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns in vitro measurements of toxicokinetic properties, including chemical-specific intrinsic hepatic clearance (Clint) and fraction unbound in plasma (fup), for a specific Chemical Insights identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_in_vitro_tk.with_raw_response.exposure_search_in_vitro_tk_by_cichem_id("CICHEM000255695")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[InVitroTkFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchInVitroTkByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_in_vitro_tk.with_raw_response.exposure_search_in_vitro_tk_by_cichem_id(
    "CICHEM000255695"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[InVitroTkFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchInVitroTkByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Internal chemical identifier used by Chemical Insights. |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[InVitroTkFullResponse](chemical_insights_api/models/in_vitro_tk_full_response.py)&#93;, [ExposureSearchInVitroTkByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_in_vitro_tk_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[InVitroTkFullResponse](chemical_insights_api/models/in_vitro_tk_full_response.py)&#93;</code> -- In vitro TK records found (may be empty array)

**On `Failure`**: `error` is <code>[ExposureSearchInVitroTkByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_in_vitro_tk_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureIntake

> Source: [ExposureIntake](chemical_insights_api/apis/exposure_intake.py)

<details>
<summary><code>def exposure_batch_search_intake_inference_by_cichem_id(body: IntakeInferenceBatchRequest | IntakeInferenceBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[IntakeInferenceFullResponse], ExposureBatchSearchIntakeInferenceByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns exposure inference records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_intake.with_raw_response.exposure_batch_search_intake_inference_by_cichem_id(
    IntakeInferenceBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IntakeInferenceFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchIntakeInferenceByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_intake.with_raw_response.exposure_batch_search_intake_inference_by_cichem_id(
    IntakeInferenceBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IntakeInferenceFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchIntakeInferenceByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[IntakeInferenceBatchRequest](chemical_insights_api/models/intake_inference_batch_request.py) \| [IntakeInferenceBatchRequestDict](chemical_insights_api/models/intake_inference_batch_request.py)</code> | Batch lookup request body containing one or more CiChem IDs |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[IntakeInferenceFullResponse](chemical_insights_api/models/intake_inference_full_response.py)&#93;, [ExposureBatchSearchIntakeInferenceByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_intake_inference_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[IntakeInferenceFullResponse](chemical_insights_api/models/intake_inference_full_response.py)&#93;</code> -- Search results. Returns 200 with an empty array if no records exist for the requested CiChem IDs.

**On `Failure`**: `error` is <code>[ExposureBatchSearchIntakeInferenceByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_intake_inference_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_batch_search_intake_pathway_by_cichem_id(body: IntakePathwayBatchRequest | IntakePathwayBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[IntakePathwayFullSearchResponse, ExposureBatchSearchIntakePathwayByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns exposure pathway records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_intake.with_raw_response.exposure_batch_search_intake_pathway_by_cichem_id(
    IntakePathwayBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IntakePathwayFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchIntakePathwayByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_intake.with_raw_response.exposure_batch_search_intake_pathway_by_cichem_id(
    IntakePathwayBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IntakePathwayFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchIntakePathwayByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[IntakePathwayBatchRequest](chemical_insights_api/models/intake_pathway_batch_request.py) \| [IntakePathwayBatchRequestDict](chemical_insights_api/models/intake_pathway_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[IntakePathwayFullSearchResponse](chemical_insights_api/models/intake_pathway_full_search_response.py), [ExposureBatchSearchIntakePathwayByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_intake_pathway_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[IntakePathwayFullSearchResponse](chemical_insights_api/models/intake_pathway_full_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[ExposureBatchSearchIntakePathwayByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_intake_pathway_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_batch_search_intake_prediction_by_cichem_id(body: IntakePredictionBatchRequest | IntakePredictionBatchRequestDict, *, projection: IntakePredictionLookupProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[IntakePredictionLookupProjectionResponse], ExposureBatchSearchIntakePredictionByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns exposure prediction records for a batch of Chemical Insights Chemical Identifiers. Supports the detail (default) and seem3-consensus-path-tiles projections.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_intake.with_raw_response.exposure_batch_search_intake_prediction_by_cichem_id(
    IntakePredictionBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IntakePredictionLookupProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchIntakePredictionByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_intake.with_raw_response.exposure_batch_search_intake_prediction_by_cichem_id(
    IntakePredictionBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IntakePredictionLookupProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchIntakePredictionByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[IntakePredictionBatchRequest](chemical_insights_api/models/intake_prediction_batch_request.py) \| [IntakePredictionBatchRequestDict](chemical_insights_api/models/intake_prediction_batch_request.py)</code> | Batch lookup request body containing one or more CiChem IDs |
| <code>projection</code> | <code>[IntakePredictionLookupProjectionOrStr](chemical_insights_api/models/enums/intake_prediction_lookup_projection.py) \| None</code> | Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary, probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd for every requested CiChem ID. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A whitespace-only projection defaults to detail.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[IntakePredictionLookupProjectionResponse](chemical_insights_api/models/unions/intake_prediction_lookup_projection_response.py)&#93;, [ExposureBatchSearchIntakePredictionByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_intake_prediction_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[IntakePredictionLookupProjectionResponse](chemical_insights_api/models/unions/intake_prediction_lookup_projection_response.py)&#93;</code> -- Search results. Returns 200 with an empty array if no records exist for the requested CiChem IDs.

**On `Failure`**: `error` is <code>[ExposureBatchSearchIntakePredictionByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_intake_prediction_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_intake_inference(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[IntakeInferenceListResponse, ExposureListIntakeInferenceErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_intake.with_raw_response.exposure_list_intake_inference()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IntakeInferenceListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIntakeInferenceErrorBody
```

**Async**

```python
result = await async_client.exposure_intake.with_raw_response.exposure_list_intake_inference()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IntakeInferenceListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIntakeInferenceErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1-10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[IntakeInferenceListResponse](chemical_insights_api/models/intake_inference_list_response.py), [ExposureListIntakeInferenceErrorBody](chemical_insights_api/errors/exposure_list_intake_inference_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[IntakeInferenceListResponse](chemical_insights_api/models/intake_inference_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListIntakeInferenceErrorBody](chemical_insights_api/errors/exposure_list_intake_inference_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_intake_pathway(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[IntakePathwayListResponse, ExposureListIntakePathwayErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_intake.with_raw_response.exposure_list_intake_pathway()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IntakePathwayListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIntakePathwayErrorBody
```

**Async**

```python
result = await async_client.exposure_intake.with_raw_response.exposure_list_intake_pathway()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IntakePathwayListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIntakePathwayErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1-10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[IntakePathwayListResponse](chemical_insights_api/models/intake_pathway_list_response.py), [ExposureListIntakePathwayErrorBody](chemical_insights_api/errors/exposure_list_intake_pathway_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[IntakePathwayListResponse](chemical_insights_api/models/intake_pathway_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListIntakePathwayErrorBody](chemical_insights_api/errors/exposure_list_intake_pathway_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_intake_prediction(*, projection: IntakePredictionListProjectionOrStr | None = None, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ExposureIntakePredictionsResponse, ExposureListIntakePredictionErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Without a projection, returns full exposure prediction records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported. The seem3-consensus-histo projection returns all SEEM3-Consensus rows as a plain array, preserving duplicates and nulls without guaranteed ordering; limit and nextCursor are ignored.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_intake.with_raw_response.exposure_list_intake_prediction(
    projection=IntakePredictionListProjection.SEEM3_CONSENSUS_HISTO
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ExposureIntakePredictionsResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIntakePredictionErrorBody
```

**Async**

```python
result = await async_client.exposure_intake.with_raw_response.exposure_list_intake_prediction(
    projection=IntakePredictionListProjection.SEEM3_CONSENSUS_HISTO
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ExposureIntakePredictionsResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIntakePredictionErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection</code> | <code>[IntakePredictionListProjectionOrStr](chemical_insights_api/models/enums/intake_prediction_list_projection.py) \| None</code> | Optional response projection. Allowed value: seem3-consensus-histo; Uppercase enum names such as SEEM3_CONSENSUS_HISTO are also accepted. Omit for the paginated full list.<br>**Default**: <code>None</code> |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1-10000; default 1000). Ignored for seem3-consensus-histo.<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page. Ignored for seem3-consensus-histo.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ExposureIntakePredictionsResponse](chemical_insights_api/models/unions/exposure_intake_predictions_response.py), [ExposureListIntakePredictionErrorBody](chemical_insights_api/errors/exposure_list_intake_prediction_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ExposureIntakePredictionsResponse](chemical_insights_api/models/unions/exposure_intake_predictions_response.py)</code> -- Without projection: wrapper with data, page-local total, suggestions, limit, and nullable nextCursor. seem3-consensus-histo: plain array of cichemId and p50 pairs.

**On `Failure`**: `error` is <code>[ExposureListIntakePredictionErrorBody](chemical_insights_api/errors/exposure_list_intake_prediction_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_intake_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[IntakeSummaryListResponse, ExposureListIntakeSummaryErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns exposure-intake summary rows (SEEM3-Consensus predictions for the Total demographic joined with Total inferences) using keyset pagination ordered by cichem_id and prediction id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_intake.with_raw_response.exposure_list_intake_summary()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IntakeSummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIntakeSummaryErrorBody
```

**Async**

```python
result = await async_client.exposure_intake.with_raw_response.exposure_list_intake_summary()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IntakeSummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListIntakeSummaryErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1-10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[IntakeSummaryListResponse](chemical_insights_api/models/intake_summary_list_response.py), [ExposureListIntakeSummaryErrorBody](chemical_insights_api/errors/exposure_list_intake_summary_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[IntakeSummaryListResponse](chemical_insights_api/models/intake_summary_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListIntakeSummaryErrorBody](chemical_insights_api/errors/exposure_list_intake_summary_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_intake_inference_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[IntakeInferenceFullResponse], ExposureSearchIntakeInferenceByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns exposure inference records for a given Chemical Insights Chemical Identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_intake.with_raw_response.exposure_search_intake_inference_by_cichem_id("CICHEM000204420")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IntakeInferenceFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIntakeInferenceByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_intake.with_raw_response.exposure_search_intake_inference_by_cichem_id(
    "CICHEM000204420"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IntakeInferenceFullResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIntakeInferenceByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Chemical Identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[IntakeInferenceFullResponse](chemical_insights_api/models/intake_inference_full_response.py)&#93;, [ExposureSearchIntakeInferenceByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_intake_inference_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[IntakeInferenceFullResponse](chemical_insights_api/models/intake_inference_full_response.py)&#93;</code> -- Search results. Returns 200 with an empty array if no records exist for the CiChem ID.

**On `Failure`**: `error` is <code>[ExposureSearchIntakeInferenceByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_intake_inference_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_intake_pathway_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[IntakePathwayFullSearchResponse, ExposureSearchIntakePathwayByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns predicted exposure pathway probabilities for a given Chemical Insights Chemical Identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_intake.with_raw_response.exposure_search_intake_pathway_by_cichem_id("CICHEM-001")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IntakePathwayFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIntakePathwayByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_intake.with_raw_response.exposure_search_intake_pathway_by_cichem_id("CICHEM-001")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type IntakePathwayFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIntakePathwayByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Chemical Identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[IntakePathwayFullSearchResponse](chemical_insights_api/models/intake_pathway_full_search_response.py), [ExposureSearchIntakePathwayByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_intake_pathway_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[IntakePathwayFullSearchResponse](chemical_insights_api/models/intake_pathway_full_search_response.py)</code> -- Search results. Returns an object with data, total, and suggestions. Empty matches return data=[].

**On `Failure`**: `error` is <code>[ExposureSearchIntakePathwayByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_intake_pathway_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_intake_prediction_by_cichem_id(cichem_id: str, *, projection: IntakePredictionLookupProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[IntakePredictionLookupProjectionResponse], ExposureSearchIntakePredictionByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns exposure prediction records for a given Chemical Insights Chemical Identifier. The seem3-consensus-path-tiles projection returns predicted exposure pathway probabilities from the SEEM framework, rounded to two decimal places, left-joined with SEEM3-Consensus predictions for inSeemAd. Pathways without a consensus prediction retain a null inSeemAd. Multiple consensus matches produce multiple rows; ordering is unspecified.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_intake.with_raw_response.exposure_search_intake_prediction_by_cichem_id(
    "CICHEM003268935", projection=IntakePredictionLookupProjection.SEEM3_CONSENSUS_PATH_TILES
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IntakePredictionLookupProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIntakePredictionByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_intake.with_raw_response.exposure_search_intake_prediction_by_cichem_id(
    "CICHEM003268935", projection=IntakePredictionLookupProjection.SEEM3_CONSENSUS_PATH_TILES
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IntakePredictionLookupProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIntakePredictionByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Chemical Identifier |
| <code>projection</code> | <code>[IntakePredictionLookupProjectionOrStr](chemical_insights_api/models/enums/intake_prediction_lookup_projection.py) \| None</code> | Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary, probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd as a plain array; returns [] if no pathways exist. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A whitespace-only projection defaults to detail.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[IntakePredictionLookupProjectionResponse](chemical_insights_api/models/unions/intake_prediction_lookup_projection_response.py)&#93;, [ExposureSearchIntakePredictionByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_intake_prediction_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[IntakePredictionLookupProjectionResponse](chemical_insights_api/models/unions/intake_prediction_lookup_projection_response.py)&#93;</code> -- Search results. Returns 200 with an empty array if no records exist for the CiChem ID.

**On `Failure`**: `error` is <code>[ExposureSearchIntakePredictionByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_intake_prediction_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_intake_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[IntakeSummaryResponse], ExposureSearchIntakeSummaryByCichemIdErrorBody]</code></summary>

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

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_intake.with_raw_response.exposure_search_intake_summary_by_cichem_id("CICHEM000225292")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IntakeSummaryResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIntakeSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_intake.with_raw_response.exposure_search_intake_summary_by_cichem_id(
    "CICHEM000225292"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[IntakeSummaryResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchIntakeSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Registry of Chemicals Identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[IntakeSummaryResponse](chemical_insights_api/models/intake_summary_response.py)&#93;, [ExposureSearchIntakeSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_intake_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[IntakeSummaryResponse](chemical_insights_api/models/intake_summary_response.py)&#93;</code> -- Exposure intake data. Returns 200 with an array of results (may be empty if no data found).

**On `Failure`**: `error` is <code>[ExposureSearchIntakeSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_intake_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureListPresence

> Source: [ExposureListPresence](chemical_insights_api/apis/exposure_list_presence.py)

<details>
<summary><code>def exposure_batch_search_list_presence_by_cichem_id(body: ListPresenceBatchRequest | ListPresenceBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ListPresenceFullSearchResponse, ExposureBatchSearchListPresenceByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns list presence data records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_list_presence.with_raw_response.exposure_batch_search_list_presence_by_cichem_id(
    ListPresenceBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ListPresenceFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchListPresenceByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_list_presence.with_raw_response.exposure_batch_search_list_presence_by_cichem_id(
    ListPresenceBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ListPresenceFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchListPresenceByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ListPresenceBatchRequest](chemical_insights_api/models/list_presence_batch_request.py) \| [ListPresenceBatchRequestDict](chemical_insights_api/models/list_presence_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ListPresenceFullSearchResponse](chemical_insights_api/models/list_presence_full_search_response.py), [ExposureBatchSearchListPresenceByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_list_presence_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ListPresenceFullSearchResponse](chemical_insights_api/models/list_presence_full_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[ExposureBatchSearchListPresenceByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_list_presence_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_list_presence(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ListPresenceListResponse, ExposureListListPresenceErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full list presence records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_list_presence.with_raw_response.exposure_list_list_presence()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ListPresenceListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListListPresenceErrorBody
```

**Async**

```python
result = await async_client.exposure_list_presence.with_raw_response.exposure_list_list_presence()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ListPresenceListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListListPresenceErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ListPresenceListResponse](chemical_insights_api/models/list_presence_list_response.py), [ExposureListListPresenceErrorBody](chemical_insights_api/errors/exposure_list_list_presence_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ListPresenceListResponse](chemical_insights_api/models/list_presence_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListListPresenceErrorBody](chemical_insights_api/errors/exposure_list_list_presence_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_list_presence_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ListPresenceResponse, ExposureSearchListPresenceByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns list presence data for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_list_presence.with_raw_response.exposure_search_list_presence_by_cichem_id("CICHEM-12345")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ListPresenceResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchListPresenceByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_list_presence.with_raw_response.exposure_search_list_presence_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ListPresenceResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchListPresenceByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Registry of Chemicals Identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ListPresenceResponse](chemical_insights_api/models/list_presence_response.py), [ExposureSearchListPresenceByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_list_presence_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ListPresenceResponse](chemical_insights_api/models/list_presence_response.py)</code> -- Search results. Returns 200 with empty array if no records exist for the CIChem ID.

**On `Failure`**: `error` is <code>[ExposureSearchListPresenceByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_list_presence_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureMedia

> Source: [ExposureMedia](chemical_insights_api/apis/exposure_media.py)

<details>
<summary><code>def exposure_batch_search_sample_summary_by_cichem_id(body: SampleSummaryBatchRequest | SampleSummaryBatchRequestDict, *, projection: SampleSummaryProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[SampleSummaryProjectionResponse], ExposureBatchSearchSampleSummaryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sample summaries for multiple chemical IDs. Supports projection selection via the projection query parameter.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_media.with_raw_response.exposure_batch_search_sample_summary_by_cichem_id(
    SampleSummaryBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=SampleSummaryProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[SampleSummaryProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchSampleSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_media.with_raw_response.exposure_batch_search_sample_summary_by_cichem_id(
    SampleSummaryBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=SampleSummaryProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[SampleSummaryProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchSampleSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[SampleSummaryBatchRequest](chemical_insights_api/models/sample_summary_batch_request.py) \| [SampleSummaryBatchRequestDict](chemical_insights_api/models/sample_summary_batch_request.py)</code> | Batch request with chemical IDs |
| <code>projection</code> | <code>[SampleSummaryProjectionOrStr](chemical_insights_api/models/enums/sample_summary_projection.py) \| None</code> | Case-insensitive response projection. Allowed values:<br>- detail (default): full dataset with all available fields<br>- cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by source and medium<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[SampleSummaryProjectionResponse](chemical_insights_api/models/unions/sample_summary_projection_response.py)&#93;, [ExposureBatchSearchSampleSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_sample_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[SampleSummaryProjectionResponse](chemical_insights_api/models/unions/sample_summary_projection_response.py)&#93;</code> -- Successful response. Returns empty array when no results found.

**On `Failure`**: `error` is <code>[ExposureBatchSearchSampleSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_sample_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_batch_search_study_detection_by_cichem_id(body: StudyDetectionBatchRequest | StudyDetectionBatchRequestDict, *, projection: StudyDetectionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[StudyDetectionProjectionResponse], ExposureBatchSearchStudyDetectionByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns study detection records for multiple chemical IDs. Supports projection selection via the projection query parameter.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_media.with_raw_response.exposure_batch_search_study_detection_by_cichem_id(
    StudyDetectionBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=StudyDetectionProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[StudyDetectionProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchStudyDetectionByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_media.with_raw_response.exposure_batch_search_study_detection_by_cichem_id(
    StudyDetectionBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=StudyDetectionProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[StudyDetectionProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchStudyDetectionByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[StudyDetectionBatchRequest](chemical_insights_api/models/study_detection_batch_request.py) \| [StudyDetectionBatchRequestDict](chemical_insights_api/models/study_detection_batch_request.py)</code> | Batch request with chemical IDs |
| <code>projection</code> | <code>[StudyDetectionProjectionOrStr](chemical_insights_api/models/enums/study_detection_projection.py) \| None</code> | Case-insensitive response projection. Allowed values:<br>- detail (default): full projection with all available fields<br>- cipher-grp-pop-by-source: aggregated study counts by source and medium<br>- cipher-grp-pop-by-country: aggregated study counts by country and medium<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[StudyDetectionProjectionResponse](chemical_insights_api/models/unions/study_detection_projection_response.py)&#93;, [ExposureBatchSearchStudyDetectionByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_study_detection_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[StudyDetectionProjectionResponse](chemical_insights_api/models/unions/study_detection_projection_response.py)&#93;</code> -- Successful response. Returns empty array when no results found.

**On `Failure`**: `error` is <code>[ExposureBatchSearchStudyDetectionByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_study_detection_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_get_media_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[MediaResponse], ExposureGetMediaByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns distinct harmonized medium values for a specific CICHEM ID from sample summaries (with detection_count > 0) and study detections.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_media.with_raw_response.exposure_get_media_by_cichem_id("CICHEM000200063")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[MediaResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureGetMediaByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_media.with_raw_response.exposure_get_media_by_cichem_id("CICHEM000200063")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[MediaResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureGetMediaByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CICHEM identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[MediaResponse](chemical_insights_api/models/media_response.py)&#93;, [ExposureGetMediaByCichemIdErrorBody](chemical_insights_api/errors/exposure_get_media_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[MediaResponse](chemical_insights_api/models/media_response.py)&#93;</code> -- List of distinct harmonized media for the specified CICHEM ID. Returns an empty array if no data is found.

**On `Failure`**: `error` is <code>[ExposureGetMediaByCichemIdErrorBody](chemical_insights_api/errors/exposure_get_media_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_get_sample_summary_by_cichem_id(cichem_id: str, *, projection: SampleSummaryProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[SampleSummaryProjectionResponse], ExposureGetSampleSummaryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sample summaries for the given chemical ID. Supports optional projection parameter to control response detail level.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_media.with_raw_response.exposure_get_sample_summary_by_cichem_id(
    "DTXCID...", projection=SampleSummaryProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[SampleSummaryProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureGetSampleSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_media.with_raw_response.exposure_get_sample_summary_by_cichem_id(
    "DTXCID...", projection=SampleSummaryProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[SampleSummaryProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureGetSampleSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical identifier |
| <code>projection</code> | <code>[SampleSummaryProjectionOrStr](chemical_insights_api/models/enums/sample_summary_projection.py) \| None</code> | Case-insensitive response projection. Allowed values:<br>- detail (default): full dataset with all available fields<br>- cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by source and medium<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[SampleSummaryProjectionResponse](chemical_insights_api/models/unions/sample_summary_projection_response.py)&#93;, [ExposureGetSampleSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_get_sample_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[SampleSummaryProjectionResponse](chemical_insights_api/models/unions/sample_summary_projection_response.py)&#93;</code> -- Successful response. Returns empty array when no results found.

**On `Failure`**: `error` is <code>[ExposureGetSampleSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_get_sample_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_get_study_detection_by_cichem_id(cichem_id: str, *, projection: StudyDetectionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[StudyDetectionProjectionResponse], ExposureGetStudyDetectionByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns study detection records for the given chemical ID. Supports optional projection parameter to control response detail level.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_media.with_raw_response.exposure_get_study_detection_by_cichem_id(
    "DTXCID...", projection=StudyDetectionProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[StudyDetectionProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureGetStudyDetectionByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_media.with_raw_response.exposure_get_study_detection_by_cichem_id(
    "DTXCID...", projection=StudyDetectionProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[StudyDetectionProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureGetStudyDetectionByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical identifier |
| <code>projection</code> | <code>[StudyDetectionProjectionOrStr](chemical_insights_api/models/enums/study_detection_projection.py) \| None</code> | Case-insensitive response projection. Allowed values:<br>- detail (default): full projection with all available fields<br>- cipher-grp-pop-by-source: aggregated study counts by source and medium<br>- cipher-grp-pop-by-country: aggregated study counts by country and medium<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[StudyDetectionProjectionResponse](chemical_insights_api/models/unions/study_detection_projection_response.py)&#93;, [ExposureGetStudyDetectionByCichemIdErrorBody](chemical_insights_api/errors/exposure_get_study_detection_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[StudyDetectionProjectionResponse](chemical_insights_api/models/unions/study_detection_projection_response.py)&#93;</code> -- Successful response. Returns empty array when no results found.

**On `Failure`**: `error` is <code>[ExposureGetStudyDetectionByCichemIdErrorBody](chemical_insights_api/errors/exposure_get_study_detection_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_media(*, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[MediaResponse], ExposureListMediaErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all distinct harmonized medium values from sample summaries (with detection_count > 0) and study detections.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_media.with_raw_response.exposure_list_media()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[MediaResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListMediaErrorBody
```

**Async**

```python
result = await async_client.exposure_media.with_raw_response.exposure_list_media()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[MediaResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListMediaErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[MediaResponse](chemical_insights_api/models/media_response.py)&#93;, [ExposureListMediaErrorBody](chemical_insights_api/errors/exposure_list_media_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[MediaResponse](chemical_insights_api/models/media_response.py)&#93;</code> -- List of distinct harmonized media. Returns an empty array if no data is found.

**On `Failure`**: `error` is <code>[ExposureListMediaErrorBody](chemical_insights_api/errors/exposure_list_media_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_sample_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[SampleSummaryListResponse, ExposureListSampleSummaryErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full sample summaries records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_media.with_raw_response.exposure_list_sample_summary()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type SampleSummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListSampleSummaryErrorBody
```

**Async**

```python
result = await async_client.exposure_media.with_raw_response.exposure_list_sample_summary()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type SampleSummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListSampleSummaryErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[SampleSummaryListResponse](chemical_insights_api/models/sample_summary_list_response.py), [ExposureListSampleSummaryErrorBody](chemical_insights_api/errors/exposure_list_sample_summary_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[SampleSummaryListResponse](chemical_insights_api/models/sample_summary_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListSampleSummaryErrorBody](chemical_insights_api/errors/exposure_list_sample_summary_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_study_detection(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[StudyDetectionListResponse, ExposureListStudyDetectionErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full study detections records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_media.with_raw_response.exposure_list_study_detection()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type StudyDetectionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListStudyDetectionErrorBody
```

**Async**

```python
result = await async_client.exposure_media.with_raw_response.exposure_list_study_detection()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type StudyDetectionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListStudyDetectionErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[StudyDetectionListResponse](chemical_insights_api/models/study_detection_list_response.py), [ExposureListStudyDetectionErrorBody](chemical_insights_api/errors/exposure_list_study_detection_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[StudyDetectionListResponse](chemical_insights_api/models/study_detection_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListStudyDetectionErrorBody](chemical_insights_api/errors/exposure_list_study_detection_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureProducts

> Source: [ExposureProducts](chemical_insights_api/apis/exposure_products.py)

<details>
<summary><code>def exposure_batch_search_product_category_by_cichem_id(body: ProductCategoryBatchRequest | ProductCategoryBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ProductCategoryFullSearchResponse, ExposureBatchSearchProductCategoryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns product category records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_products.with_raw_response.exposure_batch_search_product_category_by_cichem_id(
    ProductCategoryBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductCategoryFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchProductCategoryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_products.with_raw_response.exposure_batch_search_product_category_by_cichem_id(
    ProductCategoryBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductCategoryFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchProductCategoryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ProductCategoryBatchRequest](chemical_insights_api/models/product_category_batch_request.py) \| [ProductCategoryBatchRequestDict](chemical_insights_api/models/product_category_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ProductCategoryFullSearchResponse](chemical_insights_api/models/product_category_full_search_response.py), [ExposureBatchSearchProductCategoryByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_product_category_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ProductCategoryFullSearchResponse](chemical_insights_api/models/product_category_full_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[ExposureBatchSearchProductCategoryByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_product_category_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_batch_search_product_composition_by_cichem_id(body: ProductCompositionBatchRequest | ProductCompositionBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ProductCompositionFullSearchResponse, ExposureBatchSearchProductCompositionByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns product composition records for a batch of Chemical Insights Chemical Identifiers.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_products.with_raw_response.exposure_batch_search_product_composition_by_cichem_id(
    ProductCompositionBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductCompositionFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchProductCompositionByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_products.with_raw_response.exposure_batch_search_product_composition_by_cichem_id(
    ProductCompositionBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductCompositionFullSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureBatchSearchProductCompositionByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ProductCompositionBatchRequest](chemical_insights_api/models/product_composition_batch_request.py) \| [ProductCompositionBatchRequestDict](chemical_insights_api/models/product_composition_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ProductCompositionFullSearchResponse](chemical_insights_api/models/product_composition_full_search_response.py), [ExposureBatchSearchProductCompositionByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_product_composition_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ProductCompositionFullSearchResponse](chemical_insights_api/models/product_composition_full_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[ExposureBatchSearchProductCompositionByCichemIdErrorBody](chemical_insights_api/errors/exposure_batch_search_product_composition_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_product_category(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ProductCategoryListResponse, ExposureListProductCategoryErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full product category records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_products.with_raw_response.exposure_list_product_category()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductCategoryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListProductCategoryErrorBody
```

**Async**

```python
result = await async_client.exposure_products.with_raw_response.exposure_list_product_category()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductCategoryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListProductCategoryErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ProductCategoryListResponse](chemical_insights_api/models/product_category_list_response.py), [ExposureListProductCategoryErrorBody](chemical_insights_api/errors/exposure_list_product_category_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ProductCategoryListResponse](chemical_insights_api/models/product_category_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListProductCategoryErrorBody](chemical_insights_api/errors/exposure_list_product_category_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_product_composition(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ProductCompositionListResponse, ExposureListProductCompositionErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full product composition records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_products.with_raw_response.exposure_list_product_composition()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductCompositionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListProductCompositionErrorBody
```

**Async**

```python
result = await async_client.exposure_products.with_raw_response.exposure_list_product_composition()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductCompositionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListProductCompositionErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ProductCompositionListResponse](chemical_insights_api/models/product_composition_list_response.py), [ExposureListProductCompositionErrorBody](chemical_insights_api/errors/exposure_list_product_composition_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ProductCompositionListResponse](chemical_insights_api/models/product_composition_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListProductCompositionErrorBody](chemical_insights_api/errors/exposure_list_product_composition_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_product_category_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ProductCategoryResponse, ExposureSearchProductCategoryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns product categories for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_products.with_raw_response.exposure_search_product_category_by_cichem_id("CICHEM-12345")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductCategoryResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchProductCategoryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_products.with_raw_response.exposure_search_product_category_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductCategoryResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchProductCategoryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Registry of Chemicals Identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ProductCategoryResponse](chemical_insights_api/models/product_category_response.py), [ExposureSearchProductCategoryByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_product_category_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ProductCategoryResponse](chemical_insights_api/models/product_category_response.py)</code> -- Search results. Returns 200 with empty array if no records exist for the CIChem ID.

**On `Failure`**: `error` is <code>[ExposureSearchProductCategoryByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_product_category_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_product_composition_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ProductCompositionResponse, ExposureSearchProductCompositionByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns product compositions for a given Chemical Insights Registry of Chemicals Identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_products.with_raw_response.exposure_search_product_composition_by_cichem_id("CICHEM-12345")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductCompositionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchProductCompositionByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_products.with_raw_response.exposure_search_product_composition_by_cichem_id(
    "CICHEM-12345"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ProductCompositionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchProductCompositionByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Registry of Chemicals Identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ProductCompositionResponse](chemical_insights_api/models/product_composition_response.py), [ExposureSearchProductCompositionByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_product_composition_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ProductCompositionResponse](chemical_insights_api/models/product_composition_response.py)</code> -- Search results. Returns 200 with empty array if no records exist for the CIChem ID.

**On `Failure`**: `error` is <code>[ExposureSearchProductCompositionByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_product_composition_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureTkSummary

> Source: [ExposureTkSummary](chemical_insights_api/apis/exposure_tk_summary.py)

<details>
<summary><code>def exposure_list_tk_exec_summary(*, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HttkMetricsResponse], ExposureListTkExecSummaryErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns aggregated metrics across HTTK and IVIVE data including unique chemical counts, in-vivo data (human and animal), and HTTK measurements (measured and predicted).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_tk_summary.with_raw_response.exposure_list_tk_exec_summary()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttkMetricsResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListTkExecSummaryErrorBody
```

**Async**

```python
result = await async_client.exposure_tk_summary.with_raw_response.exposure_list_tk_exec_summary()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttkMetricsResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListTkExecSummaryErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HttkMetricsResponse](chemical_insights_api/models/httk_metrics_response.py)&#93;, [ExposureListTkExecSummaryErrorBody](chemical_insights_api/errors/exposure_list_tk_exec_summary_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HttkMetricsResponse](chemical_insights_api/models/httk_metrics_response.py)&#93;</code> -- Metrics data retrieved successfully

**On `Failure`**: `error` is <code>[ExposureListTkExecSummaryErrorBody](chemical_insights_api/errors/exposure_list_tk_exec_summary_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_tk_exec_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[TkExecSummaryResponse], ExposureSearchTkExecSummaryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns a summary of TK data availability for a specific chemical identifier across multiple tables. Checks existence in mv_chemicals, mv_httk, mv_invivo (human), mv_invivo (non-human), and mv_ivive tables.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_tk_summary.with_raw_response.exposure_search_tk_exec_summary_by_cichem_id("CICHEM000255273")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[TkExecSummaryResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchTkExecSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_tk_summary.with_raw_response.exposure_search_tk_exec_summary_by_cichem_id(
    "CICHEM000255273"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[TkExecSummaryResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchTkExecSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[TkExecSummaryResponse](chemical_insights_api/models/tk_exec_summary_response.py)&#93;, [ExposureSearchTkExecSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_tk_exec_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[TkExecSummaryResponse](chemical_insights_api/models/tk_exec_summary_response.py)&#93;</code> -- TK data availability summary (always returns 5 rows)

**On `Failure`**: `error` is <code>[ExposureSearchTkExecSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_tk_exec_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureUseDefinitions

> Source: [ExposureUseDefinitions](chemical_insights_api/apis/exposure_use_definitions.py)

<details>
<summary><code>def exposure_list_function_category_definition(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[FunctionCategoryDefinitionListResponse, ExposureListFunctionCategoryDefinitionErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns function category definition records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_use_definitions.with_raw_response.exposure_list_function_category_definition()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type FunctionCategoryDefinitionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListFunctionCategoryDefinitionErrorBody
```

**Async**

```python
result = await async_client.exposure_use_definitions.with_raw_response.exposure_list_function_category_definition()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type FunctionCategoryDefinitionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListFunctionCategoryDefinitionErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[FunctionCategoryDefinitionListResponse](chemical_insights_api/models/function_category_definition_list_response.py), [ExposureListFunctionCategoryDefinitionErrorBody](chemical_insights_api/errors/exposure_list_function_category_definition_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[FunctionCategoryDefinitionListResponse](chemical_insights_api/models/function_category_definition_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListFunctionCategoryDefinitionErrorBody](chemical_insights_api/errors/exposure_list_function_category_definition_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_list_presence_keyword_definition(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ListPresenceKeywordDefinitionListResponse, ExposureListListPresenceKeywordDefinitionErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns list presence keyword definitions records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_use_definitions.with_raw_response.exposure_list_list_presence_keyword_definition()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ListPresenceKeywordDefinitionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListListPresenceKeywordDefinitionErrorBody
```

**Async**

```python
result = await async_client.exposure_use_definitions.with_raw_response.exposure_list_list_presence_keyword_definition()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ListPresenceKeywordDefinitionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListListPresenceKeywordDefinitionErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ListPresenceKeywordDefinitionListResponse](chemical_insights_api/models/list_presence_keyword_definition_list_response.py), [ExposureListListPresenceKeywordDefinitionErrorBody](chemical_insights_api/errors/exposure_list_list_presence_keyword_definition_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ListPresenceKeywordDefinitionListResponse](chemical_insights_api/models/list_presence_keyword_definition_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListListPresenceKeywordDefinitionErrorBody](chemical_insights_api/errors/exposure_list_list_presence_keyword_definition_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_list_puc_definition(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[PucDefinitionListResponse, ExposureListPucDefinitionErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns PUC definitions records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_use_definitions.with_raw_response.exposure_list_puc_definition()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type PucDefinitionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListPucDefinitionErrorBody
```

**Async**

```python
result = await async_client.exposure_use_definitions.with_raw_response.exposure_list_puc_definition()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type PucDefinitionListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureListPucDefinitionErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[PucDefinitionListResponse](chemical_insights_api/models/puc_definition_list_response.py), [ExposureListPucDefinitionErrorBody](chemical_insights_api/errors/exposure_list_puc_definition_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[PucDefinitionListResponse](chemical_insights_api/models/puc_definition_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[ExposureListPucDefinitionErrorBody](chemical_insights_api/errors/exposure_list_puc_definition_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_function_category_definition_by_function_category(function_category: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[FunctionCategoryDefinitionDetailSearchResponse, ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns function category definition records for a given function category value.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_use_definitions.with_raw_response.exposure_search_function_category_definition_by_function_category(
    "Adhesives and Sealants"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type FunctionCategoryDefinitionDetailSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody
```

**Async**

```python
result = await async_client.exposure_use_definitions.with_raw_response.exposure_search_function_category_definition_by_function_category(
    "Adhesives and Sealants"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type FunctionCategoryDefinitionDetailSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>function_category</code> | <code>str</code> | The chemical function category to search for |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[FunctionCategoryDefinitionDetailSearchResponse](chemical_insights_api/models/function_category_definition_detail_search_response.py), [ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody](chemical_insights_api/errors/exposure_search_function_category_definition_by_function_category_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[FunctionCategoryDefinitionDetailSearchResponse](chemical_insights_api/models/function_category_definition_detail_search_response.py)</code> -- Search result wrapper with data, total, and suggestions. Empty matches return data=[].

**On `Failure`**: `error` is <code>[ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody](chemical_insights_api/errors/exposure_search_function_category_definition_by_function_category_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_list_presence_keyword_definition_by_keyword(keyword: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ListPresenceKeywordDefinitionDetailSearchResponse, ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns list presence keyword definition records for a given list presence keyword value (exact match).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_use_definitions.with_raw_response.exposure_search_list_presence_keyword_definition_by_keyword(
    "Cosmetics"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ListPresenceKeywordDefinitionDetailSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody
```

**Async**

```python
result = await async_client.exposure_use_definitions.with_raw_response.exposure_search_list_presence_keyword_definition_by_keyword(
    "Cosmetics"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ListPresenceKeywordDefinitionDetailSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>keyword</code> | <code>str</code> | The list presence keyword to search for (exact match) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ListPresenceKeywordDefinitionDetailSearchResponse](chemical_insights_api/models/list_presence_keyword_definition_detail_search_response.py), [ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody](chemical_insights_api/errors/exposure_search_list_presence_keyword_definition_by_keyword_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ListPresenceKeywordDefinitionDetailSearchResponse](chemical_insights_api/models/list_presence_keyword_definition_detail_search_response.py)</code> -- Search result wrapper with data, total, and suggestions. Empty matches return data=[].

**On `Failure`**: `error` is <code>[ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody](chemical_insights_api/errors/exposure_search_list_presence_keyword_definition_by_keyword_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def exposure_search_puc_definition_by_puc_short(puc_short: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[PucDefinitionDetailSearchResponse, ExposureSearchPucDefinitionByPucShortErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns PUC definition records for a given PUC short name value (exact match, uses index).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_use_definitions.with_raw_response.exposure_search_puc_definition_by_puc_short(
    "Arts, Crafts, and Office Supplies_art and craft supplies_paints and finishes"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type PucDefinitionDetailSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchPucDefinitionByPucShortErrorBody
```

**Async**

```python
result = await async_client.exposure_use_definitions.with_raw_response.exposure_search_puc_definition_by_puc_short(
    "Arts, Crafts, and Office Supplies_art and craft supplies_paints and finishes"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type PucDefinitionDetailSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchPucDefinitionByPucShortErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>puc_short</code> | <code>str</code> | The PUC short name to search for (exact match) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[PucDefinitionDetailSearchResponse](chemical_insights_api/models/puc_definition_detail_search_response.py), [ExposureSearchPucDefinitionByPucShortErrorBody](chemical_insights_api/errors/exposure_search_puc_definition_by_puc_short_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[PucDefinitionDetailSearchResponse](chemical_insights_api/models/puc_definition_detail_search_response.py)</code> -- Search result wrapper with data, total, and suggestions. Empty matches return data=[].

**On `Failure`**: `error` is <code>[ExposureSearchPucDefinitionByPucShortErrorBody](chemical_insights_api/errors/exposure_search_puc_definition_by_puc_short_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureUseSummary

> Source: [ExposureUseSummary](chemical_insights_api/apis/exposure_use_summary.py)

<details>
<summary><code>def exposure_search_use_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[UseSummaryResponse], ExposureSearchUseSummaryByCichemIdErrorBody]</code></summary>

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

### Usage

<dl>
<dd>

**Sync**

```python
result = client.exposure_use_summary.with_raw_response.exposure_search_use_summary_by_cichem_id("CICHEM000225292")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[UseSummaryResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchUseSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.exposure_use_summary.with_raw_response.exposure_search_use_summary_by_cichem_id(
    "CICHEM000225292"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[UseSummaryResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type ExposureSearchUseSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Registry of Chemicals Identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[UseSummaryResponse](chemical_insights_api/models/use_summary_response.py)&#93;, [ExposureSearchUseSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_use_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[UseSummaryResponse](chemical_insights_api/models/use_summary_response.py)&#93;</code> -- Executive summary statistics. Returns 200 with an array of category counts (may include zero counts).

**On `Failure`**: `error` is <code>[ExposureSearchUseSummaryByCichemIdErrorBody](chemical_insights_api/errors/exposure_search_use_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssayAnnotation

> Source: [HazardAssayAnnotation](chemical_insights_api/apis/hazard_assay_annotation.py)

<details>
<summary><code>def hazard_list_assay_annotation(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[AssayAnnotationListResponse, HazardListAssayAnnotationErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Assay Annotation records ordered by id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_annotation.with_raw_response.hazard_list_assay_annotation(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayAnnotationListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListAssayAnnotationErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_annotation.with_raw_response.hazard_list_assay_annotation(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayAnnotationListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListAssayAnnotationErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[AssayAnnotationListResponse](chemical_insights_api/models/assay_annotation_list_response.py), [HazardListAssayAnnotationErrorBody](chemical_insights_api/errors/hazard_list_assay_annotation_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[AssayAnnotationListResponse](chemical_insights_api/models/assay_annotation_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListAssayAnnotationErrorBody](chemical_insights_api/errors/hazard_list_assay_annotation_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_assay_list(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[AssayListListResponse, HazardListAssayListErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Assay Lists records ordered by id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_annotation.with_raw_response.hazard_list_assay_list(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayListListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListAssayListErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_annotation.with_raw_response.hazard_list_assay_list(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayListListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListAssayListErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[AssayListListResponse](chemical_insights_api/models/assay_list_list_response.py), [HazardListAssayListErrorBody](chemical_insights_api/errors/hazard_list_assay_list_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[AssayListListResponse](chemical_insights_api/models/assay_list_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListAssayListErrorBody](chemical_insights_api/errors/hazard_list_assay_list_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_assay_annotation_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAeidErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay annotation records for an invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_annotation.with_raw_response.hazard_search_assay_annotation_by_aeid(2112)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayAnnotationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayAnnotationByAeidErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_annotation.with_raw_response.hazard_search_assay_annotation_by_aeid(2112)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayAnnotationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayAnnotationByAeidErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>int</code> | invitrodb assay endpoint id (aeid) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[AssayAnnotationSearchResponse](chemical_insights_api/models/assay_annotation_search_response.py), [HazardSearchAssayAnnotationByAeidErrorBody](chemical_insights_api/errors/hazard_search_assay_annotation_by_aeid_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[AssayAnnotationSearchResponse](chemical_insights_api/models/assay_annotation_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchAssayAnnotationByAeidErrorBody](chemical_insights_api/errors/hazard_search_assay_annotation_by_aeid_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_assay_annotation_by_assay_name(assay_name: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAssayNameErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay annotation records matching a human-readable assay name (case-insensitive).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_annotation.with_raw_response.hazard_search_assay_annotation_by_assay_name(
    "TOX21_AChE_Fluor_Antagonist"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayAnnotationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayAnnotationByAssayNameErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_annotation.with_raw_response.hazard_search_assay_annotation_by_assay_name(
    "TOX21_AChE_Fluor_Antagonist"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayAnnotationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayAnnotationByAssayNameErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>assay_name</code> | <code>str</code> | Human-readable assay name (case-insensitive) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[AssayAnnotationSearchResponse](chemical_insights_api/models/assay_annotation_search_response.py), [HazardSearchAssayAnnotationByAssayNameErrorBody](chemical_insights_api/errors/hazard_search_assay_annotation_by_assay_name_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[AssayAnnotationSearchResponse](chemical_insights_api/models/assay_annotation_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchAssayAnnotationByAssayNameErrorBody](chemical_insights_api/errors/hazard_search_assay_annotation_by_assay_name_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_assay_annotation_by_ncbi_taxon_id(ncbi_taxon_id: int, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByNcbiTaxonIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay annotation records for a NCBI taxonomy id of the assay organism.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_annotation.with_raw_response.hazard_search_assay_annotation_by_ncbi_taxon_id(9606)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayAnnotationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayAnnotationByNcbiTaxonIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_annotation.with_raw_response.hazard_search_assay_annotation_by_ncbi_taxon_id(
    9606
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayAnnotationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayAnnotationByNcbiTaxonIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>ncbi_taxon_id</code> | <code>int</code> | NCBI taxonomy id of the assay organism |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[AssayAnnotationSearchResponse](chemical_insights_api/models/assay_annotation_search_response.py), [HazardSearchAssayAnnotationByNcbiTaxonIdErrorBody](chemical_insights_api/errors/hazard_search_assay_annotation_by_ncbi_taxon_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[AssayAnnotationSearchResponse](chemical_insights_api/models/assay_annotation_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchAssayAnnotationByNcbiTaxonIdErrorBody](chemical_insights_api/errors/hazard_search_assay_annotation_by_ncbi_taxon_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_assay_annotation_by_official_symbol(symbol: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByOfficialSymbolErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay annotation records whose semicolon-delimited official gene symbol list contains the given symbol (case-insensitive, partial match).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_annotation.with_raw_response.hazard_search_assay_annotation_by_official_symbol("ACHE")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayAnnotationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayAnnotationByOfficialSymbolErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_annotation.with_raw_response.hazard_search_assay_annotation_by_official_symbol(
    "ACHE"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayAnnotationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayAnnotationByOfficialSymbolErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>symbol</code> | <code>str</code> | Official gene symbol to search for within the semicolon-delimited gene symbol list (case-insensitive, partial match) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[AssayAnnotationSearchResponse](chemical_insights_api/models/assay_annotation_search_response.py), [HazardSearchAssayAnnotationByOfficialSymbolErrorBody](chemical_insights_api/errors/hazard_search_assay_annotation_by_official_symbol_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[AssayAnnotationSearchResponse](chemical_insights_api/models/assay_annotation_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchAssayAnnotationByOfficialSymbolErrorBody](chemical_insights_api/errors/hazard_search_assay_annotation_by_official_symbol_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_assay_annotation_by_tissue(tissue: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByTissueErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay annotation records matching a tissue of origin (case-insensitive).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_annotation.with_raw_response.hazard_search_assay_annotation_by_tissue("bone")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayAnnotationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayAnnotationByTissueErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_annotation.with_raw_response.hazard_search_assay_annotation_by_tissue("bone")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayAnnotationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayAnnotationByTissueErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>tissue</code> | <code>str</code> | Tissue of origin for the assay system (case-insensitive) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[AssayAnnotationSearchResponse](chemical_insights_api/models/assay_annotation_search_response.py), [HazardSearchAssayAnnotationByTissueErrorBody](chemical_insights_api/errors/hazard_search_assay_annotation_by_tissue_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[AssayAnnotationSearchResponse](chemical_insights_api/models/assay_annotation_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchAssayAnnotationByTissueErrorBody](chemical_insights_api/errors/hazard_search_assay_annotation_by_tissue_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_assay_list_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[AssayListSearchResponse, HazardSearchAssayListByAeidErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay list records containing an invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_annotation.with_raw_response.hazard_search_assay_list_by_aeid(1378)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayListByAeidErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_annotation.with_raw_response.hazard_search_assay_list_by_aeid(1378)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayListByAeidErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>int</code> | invitrodb assay endpoint id (aeid) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[AssayListSearchResponse](chemical_insights_api/models/assay_list_search_response.py), [HazardSearchAssayListByAeidErrorBody](chemical_insights_api/errors/hazard_search_assay_list_by_aeid_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[AssayListSearchResponse](chemical_insights_api/models/assay_list_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchAssayListByAeidErrorBody](chemical_insights_api/errors/hazard_search_assay_list_by_aeid_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_assay_list_by_name(name: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[AssayListSearchResponse, HazardSearchAssayListByNameErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assay list records matching an assay collection (list) name (case-insensitive).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_annotation.with_raw_response.hazard_search_assay_list_by_name("Developmental Toxicity")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayListByNameErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_annotation.with_raw_response.hazard_search_assay_list_by_name(
    "Developmental Toxicity"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssayListByNameErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>name</code> | <code>str</code> | Assay collection (list) name (case-insensitive) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[AssayListSearchResponse](chemical_insights_api/models/assay_list_search_response.py), [HazardSearchAssayListByNameErrorBody](chemical_insights_api/errors/hazard_search_assay_list_by_name_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[AssayListSearchResponse](chemical_insights_api/models/assay_list_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchAssayListByNameErrorBody](chemical_insights_api/errors/hazard_search_assay_list_by_name_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssayBioactivity

> Source: [HazardAssayBioactivity](chemical_insights_api/apis/hazard_assay_bioactivity.py)

<details>
<summary><code>def hazard_list_bioactivity(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[BioactivityListResponse, HazardListBioactivityErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_bioactivity.with_raw_response.hazard_list_bioactivity(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivityListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListBioactivityErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_bioactivity.with_raw_response.hazard_list_bioactivity(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivityListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListBioactivityErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[BioactivityListResponse](chemical_insights_api/models/bioactivity_list_response.py), [HazardListBioactivityErrorBody](chemical_insights_api/errors/hazard_list_bioactivity_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[BioactivityListResponse](chemical_insights_api/models/bioactivity_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListBioactivityErrorBody](chemical_insights_api/errors/hazard_list_bioactivity_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_bioactivity_assay_list(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[BioactivityAssayListListResponse, HazardListBioactivityAssayListErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Bioactivity By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_bioactivity.with_raw_response.hazard_list_bioactivity_assay_list(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivityAssayListListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListBioactivityAssayListErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_bioactivity.with_raw_response.hazard_list_bioactivity_assay_list(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivityAssayListListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListBioactivityAssayListErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[BioactivityAssayListListResponse](chemical_insights_api/models/bioactivity_assay_list_list_response.py), [HazardListBioactivityAssayListErrorBody](chemical_insights_api/errors/hazard_list_bioactivity_assay_list_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[BioactivityAssayListListResponse](chemical_insights_api/models/bioactivity_assay_list_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListBioactivityAssayListErrorBody](chemical_insights_api/errors/hazard_list_bioactivity_assay_list_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_bioactivity_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[BioactivitySummaryListResponse, HazardListBioactivitySummaryErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_bioactivity.with_raw_response.hazard_list_bioactivity_summary(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivitySummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListBioactivitySummaryErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_bioactivity.with_raw_response.hazard_list_bioactivity_summary(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivitySummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListBioactivitySummaryErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[BioactivitySummaryListResponse](chemical_insights_api/models/bioactivity_summary_list_response.py), [HazardListBioactivitySummaryErrorBody](chemical_insights_api/errors/hazard_list_bioactivity_summary_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[BioactivitySummaryListResponse](chemical_insights_api/models/bioactivity_summary_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListBioactivitySummaryErrorBody](chemical_insights_api/errors/hazard_list_bioactivity_summary_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_bioactivity_summary_assay_list(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[BioactivitySummaryAssayListListResponse, HazardListBioactivitySummaryAssayListErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_bioactivity.with_raw_response.hazard_list_bioactivity_summary_assay_list(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivitySummaryAssayListListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListBioactivitySummaryAssayListErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_bioactivity.with_raw_response.hazard_list_bioactivity_summary_assay_list(
    limit=1000
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivitySummaryAssayListListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListBioactivitySummaryAssayListErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[BioactivitySummaryAssayListListResponse](chemical_insights_api/models/bioactivity_summary_assay_list_list_response.py), [HazardListBioactivitySummaryAssayListErrorBody](chemical_insights_api/errors/hazard_list_bioactivity_summary_assay_list_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[BioactivitySummaryAssayListListResponse](chemical_insights_api/models/bioactivity_summary_assay_list_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListBioactivitySummaryAssayListErrorBody](chemical_insights_api/errors/hazard_list_bioactivity_summary_assay_list_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_minimum_bioactivity(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[MinimumBioactivityListResponse, HazardListMinimumBioactivityErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Minimum Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_bioactivity.with_raw_response.hazard_list_minimum_bioactivity(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type MinimumBioactivityListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListMinimumBioactivityErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_bioactivity.with_raw_response.hazard_list_minimum_bioactivity(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type MinimumBioactivityListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListMinimumBioactivityErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[MinimumBioactivityListResponse](chemical_insights_api/models/minimum_bioactivity_list_response.py), [HazardListMinimumBioactivityErrorBody](chemical_insights_api/errors/hazard_list_minimum_bioactivity_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[MinimumBioactivityListResponse](chemical_insights_api/models/minimum_bioactivity_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListMinimumBioactivityErrorBody](chemical_insights_api/errors/hazard_list_minimum_bioactivity_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_bioactivity_assay_list_by_cichem_id(cichem_id: str, *, projection: BioactivityAssayListProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[BioactivityAssayListProjectionResponse, HazardSearchBioactivityAssayListByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns bioactivity-by-assay-list records for the given CIChem checksum chemical identifier. Use the 'projection' parameter to select 'detail' (default, all columns), 'cipher-potency-assay-list' (compact AC50/cytotoxicity potency by assay list, representative high-confidence active hits only), or 'cipher-potency-tissue' (same, grouped by tissue).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_bioactivity.with_raw_response.hazard_search_bioactivity_assay_list_by_cichem_id(
    "CICHEM000201822", projection=BioactivityAssayListProjection.CIPHER_POTENCY_ASSAY_LIST
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivityAssayListProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchBioactivityAssayListByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_bioactivity.with_raw_response.hazard_search_bioactivity_assay_list_by_cichem_id(
    "CICHEM000201822", projection=BioactivityAssayListProjection.CIPHER_POTENCY_ASSAY_LIST
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivityAssayListProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchBioactivityAssayListByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem checksum chemical identifier |
| <code>projection</code> | <code>[BioactivityAssayListProjectionOrStr](chemical_insights_api/models/enums/bioactivity_assay_list_projection.py) \| None</code> | Response projection. The uppercase enum names POTENCY_ASSAY_LIST and POTENCY_TISSUE are also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[BioactivityAssayListProjectionResponse](chemical_insights_api/models/unions/bioactivity_assay_list_projection_response.py), [HazardSearchBioactivityAssayListByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_bioactivity_assay_list_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[BioactivityAssayListProjectionResponse](chemical_insights_api/models/unions/bioactivity_assay_list_projection_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchBioactivityAssayListByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_bioactivity_assay_list_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_bioactivity_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[BioactivitySearchResponse, HazardSearchBioactivityByAeidErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns bioactivity records for the given invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_bioactivity.with_raw_response.hazard_search_bioactivity_by_aeid(2112)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivitySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchBioactivityByAeidErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_bioactivity.with_raw_response.hazard_search_bioactivity_by_aeid(2112)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivitySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchBioactivityByAeidErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>int</code> | invitrodb assay endpoint id (aeid) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[BioactivitySearchResponse](chemical_insights_api/models/bioactivity_search_response.py), [HazardSearchBioactivityByAeidErrorBody](chemical_insights_api/errors/hazard_search_bioactivity_by_aeid_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[BioactivitySearchResponse](chemical_insights_api/models/bioactivity_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchBioactivityByAeidErrorBody](chemical_insights_api/errors/hazard_search_bioactivity_by_aeid_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_bioactivity_by_cichem_id(cichem_id: str, *, projection: BioactivityProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[BioactivityProjectionResponse, HazardSearchBioactivityByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns bioactivity records for the given CIChem checksum chemical identifier. Use the 'projection' parameter to select 'detail' (default, all columns) or 'cipher-potency-details' (compact potency/cytotoxicity/assay-annotation view).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_bioactivity.with_raw_response.hazard_search_bioactivity_by_cichem_id(
    "CICHEM000201822", projection=BioactivityProjection.CIPHER_POTENCY_DETAILS
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivityProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchBioactivityByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_bioactivity.with_raw_response.hazard_search_bioactivity_by_cichem_id(
    "CICHEM000201822", projection=BioactivityProjection.CIPHER_POTENCY_DETAILS
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivityProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchBioactivityByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem checksum chemical identifier |
| <code>projection</code> | <code>[BioactivityProjectionOrStr](chemical_insights_api/models/enums/bioactivity_projection.py) \| None</code> | Projection to return: detail (default), cipher-potency-details. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[BioactivityProjectionResponse](chemical_insights_api/models/unions/bioactivity_projection_response.py), [HazardSearchBioactivityByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_bioactivity_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[BioactivityProjectionResponse](chemical_insights_api/models/unions/bioactivity_projection_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchBioactivityByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_bioactivity_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_bioactivity_summary_assay_list_by_cichem_id(cichem_id: str, *, projection: BioactivitySummaryAssayListProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[BioactivitySummaryAssayListProjectionResponse, HazardSearchBioactivitySummaryAssayListByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns bioactivity-summary-by-assay-list records for the given CIChem checksum chemical identifier. Supports the `cipher-lst-cov-histo` (assay-list screening coverage) and `cipher-lst-active-histo` (assay-list active endpoint counts) projections.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_bioactivity.with_raw_response.hazard_search_bioactivity_summary_assay_list_by_cichem_id(
    "CICHEM000201822", projection=BioactivitySummaryAssayListProjection.CIPHER_LST_COV_HISTO
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivitySummaryAssayListProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchBioactivitySummaryAssayListByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_bioactivity.with_raw_response.hazard_search_bioactivity_summary_assay_list_by_cichem_id(
    "CICHEM000201822", projection=BioactivitySummaryAssayListProjection.CIPHER_LST_COV_HISTO
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivitySummaryAssayListProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchBioactivitySummaryAssayListByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem checksum chemical identifier |
| <code>projection</code> | <code>[BioactivitySummaryAssayListProjectionOrStr](chemical_insights_api/models/enums/bioactivity_summary_assay_list_projection.py) \| None</code> | Response projection. The uppercase enum names COVERAGE and ACTIVE are also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[BioactivitySummaryAssayListProjectionResponse](chemical_insights_api/models/unions/bioactivity_summary_assay_list_projection_response.py), [HazardSearchBioactivitySummaryAssayListByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_bioactivity_summary_assay_list_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[BioactivitySummaryAssayListProjectionResponse](chemical_insights_api/models/unions/bioactivity_summary_assay_list_projection_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchBioactivitySummaryAssayListByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_bioactivity_summary_assay_list_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_bioactivity_summary_by_cichem_id(cichem_id: str, *, projection: BioactivitySummaryProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[BioactivitySummaryProjectionResponse, HazardSearchBioactivitySummaryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns bioactivity summary records for the given CIChem checksum chemical identifier. Supports 'detail' (default, all columns), 'cipher-ta-exec-sum' (compact executive summary), and 'cipher-assay-summary' (chemistry-enriched summary for the Cipher UI) projections.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_bioactivity.with_raw_response.hazard_search_bioactivity_summary_by_cichem_id(
    "CICHEM000201822", projection=BioactivitySummaryProjection.CIPHER_TA_EXEC_SUM
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivitySummaryProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchBioactivitySummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_bioactivity.with_raw_response.hazard_search_bioactivity_summary_by_cichem_id(
    "CICHEM000201822", projection=BioactivitySummaryProjection.CIPHER_TA_EXEC_SUM
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type BioactivitySummaryProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchBioactivitySummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem checksum chemical identifier |
| <code>projection</code> | <code>[BioactivitySummaryProjectionOrStr](chemical_insights_api/models/enums/bioactivity_summary_projection.py) \| None</code> | Response projection. Allowed values: detail (default, all columns), cipher-ta-exec-sum (compact executive summary), cipher-assay-summary (chemistry-enriched summary). The uppercase enum names CIPHER_PROJECTION and CIPHER are also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[BioactivitySummaryProjectionResponse](chemical_insights_api/models/unions/bioactivity_summary_projection_response.py), [HazardSearchBioactivitySummaryByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_bioactivity_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[BioactivitySummaryProjectionResponse](chemical_insights_api/models/unions/bioactivity_summary_projection_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchBioactivitySummaryByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_bioactivity_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_minimum_bioactivity_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[MinimumBioactivitySearchResponse, HazardSearchMinimumBioactivityByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns minimum bioactivity records for the given CIChem checksum chemical identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_bioactivity.with_raw_response.hazard_search_minimum_bioactivity_by_cichem_id(
    "CICHEM000201822"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type MinimumBioactivitySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMinimumBioactivityByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_bioactivity.with_raw_response.hazard_search_minimum_bioactivity_by_cichem_id(
    "CICHEM000201822"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type MinimumBioactivitySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMinimumBioactivityByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem checksum chemical identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[MinimumBioactivitySearchResponse](chemical_insights_api/models/minimum_bioactivity_search_response.py), [HazardSearchMinimumBioactivityByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_minimum_bioactivity_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[MinimumBioactivitySearchResponse](chemical_insights_api/models/minimum_bioactivity_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchMinimumBioactivityByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_minimum_bioactivity_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssayMc

> Source: [HazardAssayMc](chemical_insights_api/apis/hazard_assay_mc.py)

<details>
<summary><code>def hazard_list_mc_all_data(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[McAllDataListResponse, HazardListMcAllDataErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Mc All Data records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_mc.with_raw_response.hazard_list_mc_all_data(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McAllDataListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListMcAllDataErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_mc.with_raw_response.hazard_list_mc_all_data(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McAllDataListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListMcAllDataErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[McAllDataListResponse](chemical_insights_api/models/mc_all_data_list_response.py), [HazardListMcAllDataErrorBody](chemical_insights_api/errors/hazard_list_mc_all_data_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[McAllDataListResponse](chemical_insights_api/models/mc_all_data_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListMcAllDataErrorBody](chemical_insights_api/errors/hazard_list_mc_all_data_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_mc_representative_sample(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[McRepresentativeSampleListResponse, HazardListMcRepresentativeSampleErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Mc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_mc.with_raw_response.hazard_list_mc_representative_sample(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McRepresentativeSampleListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListMcRepresentativeSampleErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_mc.with_raw_response.hazard_list_mc_representative_sample(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McRepresentativeSampleListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListMcRepresentativeSampleErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[McRepresentativeSampleListResponse](chemical_insights_api/models/mc_representative_sample_list_response.py), [HazardListMcRepresentativeSampleErrorBody](chemical_insights_api/errors/hazard_list_mc_representative_sample_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[McRepresentativeSampleListResponse](chemical_insights_api/models/mc_representative_sample_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListMcRepresentativeSampleErrorBody](chemical_insights_api/errors/hazard_list_mc_representative_sample_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_mc_summary(*, projection: McSummaryProjectionOrStr | None = None, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[McSummaryProjectionResponse, HazardListMcSummaryErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Without a projection parameter, returns full mc bioactivity summary records ordered by cichem_id and id, using keyset pagination (limit, nextCursor); total is the page size and traversal is not a snapshot. When a projection parameter is supplied, returns all records without pagination using `cipher-mc-sum-med-ac50` (cichem/DTXSID, median AC50, log10 median AC50). page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_mc.with_raw_response.hazard_list_mc_summary(
    projection=McSummaryProjection.CIPHER_MC_SUM_MED_AC50, limit=1000
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McSummaryProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListMcSummaryErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_mc.with_raw_response.hazard_list_mc_summary(
    projection=McSummaryProjection.CIPHER_MC_SUM_MED_AC50, limit=1000
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McSummaryProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListMcSummaryErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>projection</code> | <code>[McSummaryProjectionOrStr](chemical_insights_api/models/enums/mc_summary_projection.py) \| None</code> | Response projection. When omitted, the paginated full list is returned. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection is treated as omitted.<br>**Default**: <code>None</code> |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000). Only applies when projection is not supplied.<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page. Only applies when projection is not supplied.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[McSummaryProjectionResponse](chemical_insights_api/models/unions/mc_summary_projection_response.py), [HazardListMcSummaryErrorBody](chemical_insights_api/errors/hazard_list_mc_summary_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[McSummaryProjectionResponse](chemical_insights_api/models/unions/mc_summary_projection_response.py)</code> -- Keyset page (no projection) or cipher-mc-sum-med-ac50 search result wrapper (with projection)

**On `Failure`**: `error` is <code>[HazardListMcSummaryErrorBody](chemical_insights_api/errors/hazard_list_mc_summary_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_mc_summary_assay_list(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[McSummaryAssayListListResponse, HazardListMcSummaryAssayListErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Mc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_mc.with_raw_response.hazard_list_mc_summary_assay_list(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McSummaryAssayListListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListMcSummaryAssayListErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_mc.with_raw_response.hazard_list_mc_summary_assay_list(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McSummaryAssayListListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListMcSummaryAssayListErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[McSummaryAssayListListResponse](chemical_insights_api/models/mc_summary_assay_list_list_response.py), [HazardListMcSummaryAssayListErrorBody](chemical_insights_api/errors/hazard_list_mc_summary_assay_list_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[McSummaryAssayListListResponse](chemical_insights_api/models/mc_summary_assay_list_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListMcSummaryAssayListErrorBody](chemical_insights_api/errors/hazard_list_mc_summary_assay_list_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_mc_all_data_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[McAllDataSearchResponse, HazardSearchMcAllDataByAeidErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc all data records for the given invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_mc.with_raw_response.hazard_search_mc_all_data_by_aeid(1378)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McAllDataSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcAllDataByAeidErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_mc.with_raw_response.hazard_search_mc_all_data_by_aeid(1378)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McAllDataSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcAllDataByAeidErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>int</code> | invitrodb assay endpoint id (aeid) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[McAllDataSearchResponse](chemical_insights_api/models/mc_all_data_search_response.py), [HazardSearchMcAllDataByAeidErrorBody](chemical_insights_api/errors/hazard_search_mc_all_data_by_aeid_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[McAllDataSearchResponse](chemical_insights_api/models/mc_all_data_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchMcAllDataByAeidErrorBody](chemical_insights_api/errors/hazard_search_mc_all_data_by_aeid_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_mc_all_data_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[McAllDataSearchResponse, HazardSearchMcAllDataByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc all data records for the given CIChem checksum chemical identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_mc.with_raw_response.hazard_search_mc_all_data_by_cichem_id("CICHEM000201822")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McAllDataSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcAllDataByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_mc.with_raw_response.hazard_search_mc_all_data_by_cichem_id("CICHEM000201822")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McAllDataSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcAllDataByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem checksum chemical identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[McAllDataSearchResponse](chemical_insights_api/models/mc_all_data_search_response.py), [HazardSearchMcAllDataByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_mc_all_data_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[McAllDataSearchResponse](chemical_insights_api/models/mc_all_data_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchMcAllDataByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_mc_all_data_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_mc_representative_sample_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[McRepresentativeSampleSearchResponse, HazardSearchMcRepresentativeSampleByAeidErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc representative sample records for the given invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_mc.with_raw_response.hazard_search_mc_representative_sample_by_aeid(1378)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McRepresentativeSampleSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcRepresentativeSampleByAeidErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_mc.with_raw_response.hazard_search_mc_representative_sample_by_aeid(1378)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McRepresentativeSampleSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcRepresentativeSampleByAeidErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>int</code> | invitrodb assay endpoint id (aeid) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[McRepresentativeSampleSearchResponse](chemical_insights_api/models/mc_representative_sample_search_response.py), [HazardSearchMcRepresentativeSampleByAeidErrorBody](chemical_insights_api/errors/hazard_search_mc_representative_sample_by_aeid_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[McRepresentativeSampleSearchResponse](chemical_insights_api/models/mc_representative_sample_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchMcRepresentativeSampleByAeidErrorBody](chemical_insights_api/errors/hazard_search_mc_representative_sample_by_aeid_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_mc_representative_sample_by_cichem_id(cichem_id: str, *, projection: McRepresentativeSampleProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[McRepresentativeSampleProjectionResponse, HazardSearchMcRepresentativeSampleByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc representative sample records for the given CIChem checksum chemical identifier. Supports 'detail' (default, all columns) and 'cipher-mbc-dist-histo' (active-hit AC50 potency, compact) projections.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_mc.with_raw_response.hazard_search_mc_representative_sample_by_cichem_id(
    "CICHEM000201822", projection=McRepresentativeSampleProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McRepresentativeSampleProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcRepresentativeSampleByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_mc.with_raw_response.hazard_search_mc_representative_sample_by_cichem_id(
    "CICHEM000201822", projection=McRepresentativeSampleProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McRepresentativeSampleProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcRepresentativeSampleByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem checksum chemical identifier |
| <code>projection</code> | <code>[McRepresentativeSampleProjectionOrStr](chemical_insights_api/models/enums/mc_representative_sample_projection.py) \| None</code> | Response projection. Allowed values: detail (default, all columns), cipher-mbc-dist-histo (active-hit AC50 potency, compact). The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[McRepresentativeSampleProjectionResponse](chemical_insights_api/models/unions/mc_representative_sample_projection_response.py), [HazardSearchMcRepresentativeSampleByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_mc_representative_sample_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[McRepresentativeSampleProjectionResponse](chemical_insights_api/models/unions/mc_representative_sample_projection_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchMcRepresentativeSampleByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_mc_representative_sample_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_mc_summary_assay_list_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact match).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_mc.with_raw_response.hazard_search_mc_summary_assay_list_by_cichem_id("CICHEM000201822")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McSummaryAssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcSummaryAssayListByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_mc.with_raw_response.hazard_search_mc_summary_assay_list_by_cichem_id(
    "CICHEM000201822"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McSummaryAssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcSummaryAssayListByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem checksum chemical identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[McSummaryAssayListSearchResponse](chemical_insights_api/models/mc_summary_assay_list_search_response.py), [HazardSearchMcSummaryAssayListByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_mc_summary_assay_list_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[McSummaryAssayListSearchResponse](chemical_insights_api/models/mc_summary_assay_list_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchMcSummaryAssayListByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_mc_summary_assay_list_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_mc_summary_assay_list_by_id(assay_list_id: int, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc bioactivity summary by assay list records for the given invitrodb assay list (collection) id (exact match).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_mc.with_raw_response.hazard_search_mc_summary_assay_list_by_id(158)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McSummaryAssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcSummaryAssayListByIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_mc.with_raw_response.hazard_search_mc_summary_assay_list_by_id(158)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McSummaryAssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcSummaryAssayListByIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>assay_list_id</code> | <code>int</code> | invitrodb assay list (collection) id |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[McSummaryAssayListSearchResponse](chemical_insights_api/models/mc_summary_assay_list_search_response.py), [HazardSearchMcSummaryAssayListByIdErrorBody](chemical_insights_api/errors/hazard_search_mc_summary_assay_list_by_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[McSummaryAssayListSearchResponse](chemical_insights_api/models/mc_summary_assay_list_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchMcSummaryAssayListByIdErrorBody](chemical_insights_api/errors/hazard_search_mc_summary_assay_list_by_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_mc_summary_assay_list_by_name(assay_list_name: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByNameErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc bioactivity summary by assay list records whose assay collection (list) name contains the given value, using a case-insensitive partial match (ILIKE).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_mc.with_raw_response.hazard_search_mc_summary_assay_list_by_name("Cardiotoxicity")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McSummaryAssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcSummaryAssayListByNameErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_mc.with_raw_response.hazard_search_mc_summary_assay_list_by_name(
    "Cardiotoxicity"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McSummaryAssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcSummaryAssayListByNameErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>assay_list_name</code> | <code>str</code> | Assay collection (list) name search term (case-insensitive partial match) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[McSummaryAssayListSearchResponse](chemical_insights_api/models/mc_summary_assay_list_search_response.py), [HazardSearchMcSummaryAssayListByNameErrorBody](chemical_insights_api/errors/hazard_search_mc_summary_assay_list_by_name_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[McSummaryAssayListSearchResponse](chemical_insights_api/models/mc_summary_assay_list_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchMcSummaryAssayListByNameErrorBody](chemical_insights_api/errors/hazard_search_mc_summary_assay_list_by_name_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_mc_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[McSummarySearchResponse, HazardSearchMcSummaryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns mc bioactivity summary records for the given CIChem checksum chemical identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_mc.with_raw_response.hazard_search_mc_summary_by_cichem_id("CICHEM000201822")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McSummarySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_mc.with_raw_response.hazard_search_mc_summary_by_cichem_id("CICHEM000201822")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type McSummarySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchMcSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem checksum chemical identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[McSummarySearchResponse](chemical_insights_api/models/mc_summary_search_response.py), [HazardSearchMcSummaryByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_mc_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[McSummarySearchResponse](chemical_insights_api/models/mc_summary_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchMcSummaryByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_mc_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssaySc

> Source: [HazardAssaySc](chemical_insights_api/apis/hazard_assay_sc.py)

<details>
<summary><code>def hazard_list_sc_all_data(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ScAllDataListResponse, HazardListScAllDataErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Sc All Data records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_sc.with_raw_response.hazard_list_sc_all_data(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScAllDataListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListScAllDataErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_sc.with_raw_response.hazard_list_sc_all_data(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScAllDataListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListScAllDataErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ScAllDataListResponse](chemical_insights_api/models/sc_all_data_list_response.py), [HazardListScAllDataErrorBody](chemical_insights_api/errors/hazard_list_sc_all_data_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ScAllDataListResponse](chemical_insights_api/models/sc_all_data_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListScAllDataErrorBody](chemical_insights_api/errors/hazard_list_sc_all_data_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_sc_representative_sample(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ScRepresentativeSampleListResponse, HazardListScRepresentativeSampleErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Sc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_sc.with_raw_response.hazard_list_sc_representative_sample(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScRepresentativeSampleListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListScRepresentativeSampleErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_sc.with_raw_response.hazard_list_sc_representative_sample(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScRepresentativeSampleListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListScRepresentativeSampleErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ScRepresentativeSampleListResponse](chemical_insights_api/models/sc_representative_sample_list_response.py), [HazardListScRepresentativeSampleErrorBody](chemical_insights_api/errors/hazard_list_sc_representative_sample_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ScRepresentativeSampleListResponse](chemical_insights_api/models/sc_representative_sample_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListScRepresentativeSampleErrorBody](chemical_insights_api/errors/hazard_list_sc_representative_sample_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_sc_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ScSummaryListResponse, HazardListScSummaryErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Sc Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_sc.with_raw_response.hazard_list_sc_summary(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScSummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListScSummaryErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_sc.with_raw_response.hazard_list_sc_summary(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScSummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListScSummaryErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ScSummaryListResponse](chemical_insights_api/models/sc_summary_list_response.py), [HazardListScSummaryErrorBody](chemical_insights_api/errors/hazard_list_sc_summary_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ScSummaryListResponse](chemical_insights_api/models/sc_summary_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListScSummaryErrorBody](chemical_insights_api/errors/hazard_list_sc_summary_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_sc_summary_assay_list(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ScSummaryAssayListListResponse, HazardListScSummaryAssayListErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full Sc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_sc.with_raw_response.hazard_list_sc_summary_assay_list(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScSummaryAssayListListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListScSummaryAssayListErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_sc.with_raw_response.hazard_list_sc_summary_assay_list(limit=1000)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScSummaryAssayListListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListScSummaryAssayListErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ScSummaryAssayListListResponse](chemical_insights_api/models/sc_summary_assay_list_list_response.py), [HazardListScSummaryAssayListErrorBody](chemical_insights_api/errors/hazard_list_sc_summary_assay_list_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ScSummaryAssayListListResponse](chemical_insights_api/models/sc_summary_assay_list_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListScSummaryAssayListErrorBody](chemical_insights_api/errors/hazard_list_sc_summary_assay_list_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_sc_all_data_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ScAllDataSearchResponse, HazardSearchScAllDataByAeidErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc all data records for the given invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_sc.with_raw_response.hazard_search_sc_all_data_by_aeid(69)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScAllDataSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScAllDataByAeidErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_sc.with_raw_response.hazard_search_sc_all_data_by_aeid(69)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScAllDataSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScAllDataByAeidErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>int</code> | invitrodb assay endpoint id (aeid) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ScAllDataSearchResponse](chemical_insights_api/models/sc_all_data_search_response.py), [HazardSearchScAllDataByAeidErrorBody](chemical_insights_api/errors/hazard_search_sc_all_data_by_aeid_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ScAllDataSearchResponse](chemical_insights_api/models/sc_all_data_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchScAllDataByAeidErrorBody](chemical_insights_api/errors/hazard_search_sc_all_data_by_aeid_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_sc_all_data_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ScAllDataSearchResponse, HazardSearchScAllDataByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc all data records for the given CIChem checksum chemical identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_sc.with_raw_response.hazard_search_sc_all_data_by_cichem_id("CICHEM000201822")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScAllDataSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScAllDataByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_sc.with_raw_response.hazard_search_sc_all_data_by_cichem_id("CICHEM000201822")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScAllDataSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScAllDataByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem checksum chemical identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ScAllDataSearchResponse](chemical_insights_api/models/sc_all_data_search_response.py), [HazardSearchScAllDataByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_sc_all_data_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ScAllDataSearchResponse](chemical_insights_api/models/sc_all_data_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchScAllDataByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_sc_all_data_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_sc_representative_sample_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByAeidErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc representative sample records for the given invitrodb assay endpoint id (aeid).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_sc.with_raw_response.hazard_search_sc_representative_sample_by_aeid(63)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScRepresentativeSampleSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScRepresentativeSampleByAeidErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_sc.with_raw_response.hazard_search_sc_representative_sample_by_aeid(63)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScRepresentativeSampleSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScRepresentativeSampleByAeidErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>aeid</code> | <code>int</code> | invitrodb assay endpoint id (aeid) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ScRepresentativeSampleSearchResponse](chemical_insights_api/models/sc_representative_sample_search_response.py), [HazardSearchScRepresentativeSampleByAeidErrorBody](chemical_insights_api/errors/hazard_search_sc_representative_sample_by_aeid_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ScRepresentativeSampleSearchResponse](chemical_insights_api/models/sc_representative_sample_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchScRepresentativeSampleByAeidErrorBody](chemical_insights_api/errors/hazard_search_sc_representative_sample_by_aeid_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_sc_representative_sample_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc representative sample records for the given CIChem checksum chemical identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_sc.with_raw_response.hazard_search_sc_representative_sample_by_cichem_id("CICHEM000201822")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScRepresentativeSampleSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScRepresentativeSampleByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_sc.with_raw_response.hazard_search_sc_representative_sample_by_cichem_id(
    "CICHEM000201822"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScRepresentativeSampleSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScRepresentativeSampleByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem checksum chemical identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ScRepresentativeSampleSearchResponse](chemical_insights_api/models/sc_representative_sample_search_response.py), [HazardSearchScRepresentativeSampleByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_sc_representative_sample_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ScRepresentativeSampleSearchResponse](chemical_insights_api/models/sc_representative_sample_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchScRepresentativeSampleByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_sc_representative_sample_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_sc_summary_assay_list_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact match).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_sc.with_raw_response.hazard_search_sc_summary_assay_list_by_cichem_id("CICHEM000201822")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScSummaryAssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScSummaryAssayListByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_sc.with_raw_response.hazard_search_sc_summary_assay_list_by_cichem_id(
    "CICHEM000201822"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScSummaryAssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScSummaryAssayListByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem checksum chemical identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ScSummaryAssayListSearchResponse](chemical_insights_api/models/sc_summary_assay_list_search_response.py), [HazardSearchScSummaryAssayListByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_sc_summary_assay_list_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ScSummaryAssayListSearchResponse](chemical_insights_api/models/sc_summary_assay_list_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchScSummaryAssayListByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_sc_summary_assay_list_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_sc_summary_assay_list_by_id(assay_list_id: int, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc bioactivity summary by assay list records for the given invitrodb assay list (collection) id (exact match).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_sc.with_raw_response.hazard_search_sc_summary_assay_list_by_id(151)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScSummaryAssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScSummaryAssayListByIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_sc.with_raw_response.hazard_search_sc_summary_assay_list_by_id(151)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScSummaryAssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScSummaryAssayListByIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>assay_list_id</code> | <code>int</code> | invitrodb assay list (collection) id |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ScSummaryAssayListSearchResponse](chemical_insights_api/models/sc_summary_assay_list_search_response.py), [HazardSearchScSummaryAssayListByIdErrorBody](chemical_insights_api/errors/hazard_search_sc_summary_assay_list_by_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ScSummaryAssayListSearchResponse](chemical_insights_api/models/sc_summary_assay_list_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchScSummaryAssayListByIdErrorBody](chemical_insights_api/errors/hazard_search_sc_summary_assay_list_by_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_sc_summary_assay_list_by_name(assay_list_name: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByNameErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc bioactivity summary by assay list records whose assay collection (list) name contains the given value, using a case-insensitive partial match (ILIKE).

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_sc.with_raw_response.hazard_search_sc_summary_assay_list_by_name("ToxCast ER")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScSummaryAssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScSummaryAssayListByNameErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_sc.with_raw_response.hazard_search_sc_summary_assay_list_by_name("ToxCast ER")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScSummaryAssayListSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScSummaryAssayListByNameErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>assay_list_name</code> | <code>str</code> | Assay collection (list) name search term (case-insensitive partial match) |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ScSummaryAssayListSearchResponse](chemical_insights_api/models/sc_summary_assay_list_search_response.py), [HazardSearchScSummaryAssayListByNameErrorBody](chemical_insights_api/errors/hazard_search_sc_summary_assay_list_by_name_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ScSummaryAssayListSearchResponse](chemical_insights_api/models/sc_summary_assay_list_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchScSummaryAssayListByNameErrorBody](chemical_insights_api/errors/hazard_search_sc_summary_assay_list_by_name_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_sc_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ScSummarySearchResponse, HazardSearchScSummaryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns sc bioactivity summary records for the given CIChem checksum chemical identifier.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assay_sc.with_raw_response.hazard_search_sc_summary_by_cichem_id("CICHEM000201822")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScSummarySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assay_sc.with_raw_response.hazard_search_sc_summary_by_cichem_id("CICHEM000201822")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ScSummarySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchScSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem checksum chemical identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ScSummarySearchResponse](chemical_insights_api/models/sc_summary_search_response.py), [HazardSearchScSummaryByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_sc_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ScSummarySearchResponse](chemical_insights_api/models/sc_summary_search_response.py)</code> -- Search result wrapper

**On `Failure`**: `error` is <code>[HazardSearchScSummaryByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_sc_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssessments

> Source: [HazardAssessments](chemical_insights_api/apis/hazard_assessments.py)

<details>
<summary><code>def hazard_batch_search_assessment_by_cichem_id(body: AssessmentBatchByCichemIdRequest | AssessmentBatchByCichemIdRequestDict, *, projection: AssessmentProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[AssessmentProjectionResponse, HazardBatchSearchAssessmentByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns assessments for a batch of Chemical Insights Unique Chemical IDs.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assessments.with_raw_response.hazard_batch_search_assessment_by_cichem_id(
    AssessmentBatchByCichemIdRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssessmentProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchAssessmentByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assessments.with_raw_response.hazard_batch_search_assessment_by_cichem_id(
    AssessmentBatchByCichemIdRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssessmentProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchAssessmentByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[AssessmentBatchByCichemIdRequest](chemical_insights_api/models/assessment_batch_by_cichem_id_request.py) \| [AssessmentBatchByCichemIdRequestDict](chemical_insights_api/models/assessment_batch_by_cichem_id_request.py)</code> | Batch lookup request by cichem_id values |
| <code>projection</code> | <code>[AssessmentProjectionOrStr](chemical_insights_api/models/enums/assessment_projection.py) \| None</code> | Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, noncancer-assessments, assessments-cancer-potency. The uppercase enum names are also accepted, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[AssessmentProjectionResponse](chemical_insights_api/models/unions/assessment_projection_response.py), [HazardBatchSearchAssessmentByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_assessment_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[AssessmentProjectionResponse](chemical_insights_api/models/unions/assessment_projection_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[HazardBatchSearchAssessmentByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_assessment_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_batch_search_carcinogenic_classification_by_cichem_id(body: CarcinogenicClassificationBatchByCichemIdRequest | CarcinogenicClassificationBatchByCichemIdRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CarcinogenicClassificationSearchResponse, HazardBatchSearchCarcinogenicClassificationByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns carcinogenic classification records for a batch of Chemical Insights Unique Chemical IDs.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assessments.with_raw_response.hazard_batch_search_carcinogenic_classification_by_cichem_id(
    CarcinogenicClassificationBatchByCichemIdRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CarcinogenicClassificationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchCarcinogenicClassificationByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assessments.with_raw_response.hazard_batch_search_carcinogenic_classification_by_cichem_id(
    CarcinogenicClassificationBatchByCichemIdRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CarcinogenicClassificationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchCarcinogenicClassificationByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[CarcinogenicClassificationBatchByCichemIdRequest](chemical_insights_api/models/carcinogenic_classification_batch_by_cichem_id_request.py) \| [CarcinogenicClassificationBatchByCichemIdRequestDict](chemical_insights_api/models/carcinogenic_classification_batch_by_cichem_id_request.py)</code> | Batch lookup request by cichem_id values |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CarcinogenicClassificationSearchResponse](chemical_insights_api/models/carcinogenic_classification_search_response.py), [HazardBatchSearchCarcinogenicClassificationByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_carcinogenic_classification_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CarcinogenicClassificationSearchResponse](chemical_insights_api/models/carcinogenic_classification_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[HazardBatchSearchCarcinogenicClassificationByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_carcinogenic_classification_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_assessment(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[AssessmentListResponse, HazardListAssessmentErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full assessment records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assessments.with_raw_response.hazard_list_assessment()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssessmentListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListAssessmentErrorBody
```

**Async**

```python
result = await async_client.hazard_assessments.with_raw_response.hazard_list_assessment()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssessmentListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListAssessmentErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[AssessmentListResponse](chemical_insights_api/models/assessment_list_response.py), [HazardListAssessmentErrorBody](chemical_insights_api/errors/hazard_list_assessment_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[AssessmentListResponse](chemical_insights_api/models/assessment_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListAssessmentErrorBody](chemical_insights_api/errors/hazard_list_assessment_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_carcinogenic_classification(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CarcinogenicClassificationListResponse, HazardListCarcinogenicClassificationErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns carcinogenic classification records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assessments.with_raw_response.hazard_list_carcinogenic_classification()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CarcinogenicClassificationListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListCarcinogenicClassificationErrorBody
```

**Async**

```python
result = await async_client.hazard_assessments.with_raw_response.hazard_list_carcinogenic_classification()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CarcinogenicClassificationListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListCarcinogenicClassificationErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CarcinogenicClassificationListResponse](chemical_insights_api/models/carcinogenic_classification_list_response.py), [HazardListCarcinogenicClassificationErrorBody](chemical_insights_api/errors/hazard_list_carcinogenic_classification_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CarcinogenicClassificationListResponse](chemical_insights_api/models/carcinogenic_classification_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListCarcinogenicClassificationErrorBody](chemical_insights_api/errors/hazard_list_carcinogenic_classification_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_assessment_by_cichem_id(cichem_id: str, *, projection: AssessmentProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[AssessmentProjectionResponse, HazardSearchAssessmentByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns hazard assessment records for a single Chemical Insights Unique Chemical ID. Empty matches return data=[].

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assessments.with_raw_response.hazard_search_assessment_by_cichem_id("CICHEM000242008")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssessmentProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssessmentByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assessments.with_raw_response.hazard_search_assessment_by_cichem_id(
    "CICHEM000242008"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type AssessmentProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchAssessmentByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Unique Chemical ID |
| <code>projection</code> | <code>[AssessmentProjectionOrStr](chemical_insights_api/models/enums/assessment_projection.py) \| None</code> | Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, noncancer-assessments, assessments-cancer-potency. The uppercase enum names CIPHER_EXEC_SUMMARY, NONCANCER_ASSESSMENTS, and ASSESSMENTS_CANCER_POTENCY are also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[AssessmentProjectionResponse](chemical_insights_api/models/unions/assessment_projection_response.py), [HazardSearchAssessmentByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_assessment_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[AssessmentProjectionResponse](chemical_insights_api/models/unions/assessment_projection_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[HazardSearchAssessmentByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_assessment_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_carcinogenic_classification_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[CarcinogenicClassificationSearchResponse, HazardSearchCarcinogenicClassificationByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns carcinogenic classification records for one Chemical Insights Unique Chemical ID. Empty matches return data=[].

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_assessments.with_raw_response.hazard_search_carcinogenic_classification_by_cichem_id(
    "CICHEM000215970"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CarcinogenicClassificationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchCarcinogenicClassificationByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_assessments.with_raw_response.hazard_search_carcinogenic_classification_by_cichem_id(
    "CICHEM000215970"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type CarcinogenicClassificationSearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchCarcinogenicClassificationByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Unique Chemical ID |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[CarcinogenicClassificationSearchResponse](chemical_insights_api/models/carcinogenic_classification_search_response.py), [HazardSearchCarcinogenicClassificationByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_carcinogenic_classification_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[CarcinogenicClassificationSearchResponse](chemical_insights_api/models/carcinogenic_classification_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[HazardSearchCarcinogenicClassificationByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_carcinogenic_classification_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## HazardHtpp

> Source: [HazardHtpp](chemical_insights_api/apis/hazard_htpp.py)

<details>
<summary><code>def hazard_batch_search_htpp_category_by_cichem_id(body: HtppCategoryBatchRequest | HtppCategoryBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HtppCategoryResponse], HazardBatchSearchHtppCategoryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTPP category records for a batch of Chemical Insights Unique Chemical IDs.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_htpp.with_raw_response.hazard_batch_search_htpp_category_by_cichem_id(
    HtppCategoryBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HtppCategoryResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchHtppCategoryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_htpp.with_raw_response.hazard_batch_search_htpp_category_by_cichem_id(
    HtppCategoryBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HtppCategoryResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchHtppCategoryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[HtppCategoryBatchRequest](chemical_insights_api/models/htpp_category_batch_request.py) \| [HtppCategoryBatchRequestDict](chemical_insights_api/models/htpp_category_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HtppCategoryResponse](chemical_insights_api/models/htpp_category_response.py)&#93;, [HazardBatchSearchHtppCategoryByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_htpp_category_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HtppCategoryResponse](chemical_insights_api/models/htpp_category_response.py)&#93;</code> -- List of HTPP category records

**On `Failure`**: `error` is <code>[HazardBatchSearchHtppCategoryByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_htpp_category_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_batch_search_htpp_feature_by_cichem_id(body: HtppFeatureBatchRequest | HtppFeatureBatchRequestDict, *, projection: HtppFeatureProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HtppFeatureProjectionResponse], HazardBatchSearchHtppFeatureByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTPP feature records for a batch of Chemical Insights Unique Chemical IDs. Supported projections: detail (default), cipher-htpp-feature.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_htpp.with_raw_response.hazard_batch_search_htpp_feature_by_cichem_id(
    HtppFeatureBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]), projection=HtppFeatureProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HtppFeatureProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchHtppFeatureByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_htpp.with_raw_response.hazard_batch_search_htpp_feature_by_cichem_id(
    HtppFeatureBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]), projection=HtppFeatureProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HtppFeatureProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchHtppFeatureByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[HtppFeatureBatchRequest](chemical_insights_api/models/htpp_feature_batch_request.py) \| [HtppFeatureBatchRequestDict](chemical_insights_api/models/htpp_feature_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>projection</code> | <code>[HtppFeatureProjectionOrStr](chemical_insights_api/models/enums/htpp_feature_projection.py) \| None</code> | Response projection. Allowed values: detail (default) or cipher-htpp-feature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HtppFeatureProjectionResponse](chemical_insights_api/models/unions/htpp_feature_projection_response.py)&#93;, [HazardBatchSearchHtppFeatureByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_htpp_feature_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HtppFeatureProjectionResponse](chemical_insights_api/models/unions/htpp_feature_projection_response.py)&#93;</code> -- List of HTPP feature records

**On `Failure`**: `error` is <code>[HazardBatchSearchHtppFeatureByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_htpp_feature_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_batch_search_htpp_pod_by_cichem_id(body: HtppPodBatchRequest | HtppPodBatchRequestDict, *, projection: HtppPodProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HtppPodProjectionResponse], HazardBatchSearchHtppPodByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTPP POD records for a batch of Chemical Insights Unique Chemical IDs. Supported projections: detail (default), cipher-pod.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_htpp.with_raw_response.hazard_batch_search_htpp_pod_by_cichem_id(
    HtppPodBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]), projection=HtppPodProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HtppPodProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchHtppPodByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_htpp.with_raw_response.hazard_batch_search_htpp_pod_by_cichem_id(
    HtppPodBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]), projection=HtppPodProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HtppPodProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchHtppPodByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[HtppPodBatchRequest](chemical_insights_api/models/htpp_pod_batch_request.py) \| [HtppPodBatchRequestDict](chemical_insights_api/models/htpp_pod_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>projection</code> | <code>[HtppPodProjectionOrStr](chemical_insights_api/models/enums/htpp_pod_projection.py) \| None</code> | Response projection. Allowed values: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HtppPodProjectionResponse](chemical_insights_api/models/unions/htpp_pod_projection_response.py)&#93;, [HazardBatchSearchHtppPodByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_htpp_pod_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HtppPodProjectionResponse](chemical_insights_api/models/unions/htpp_pod_projection_response.py)&#93;</code> -- List of HTPP POD records

**On `Failure`**: `error` is <code>[HazardBatchSearchHtppPodByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_htpp_pod_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_htpp_category(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[HtppCategoryListResponse, HazardListHtppCategoryErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full HTPP category records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_htpp.with_raw_response.hazard_list_htpp_category()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type HtppCategoryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListHtppCategoryErrorBody
```

**Async**

```python
result = await async_client.hazard_htpp.with_raw_response.hazard_list_htpp_category()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type HtppCategoryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListHtppCategoryErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[HtppCategoryListResponse](chemical_insights_api/models/htpp_category_list_response.py), [HazardListHtppCategoryErrorBody](chemical_insights_api/errors/hazard_list_htpp_category_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[HtppCategoryListResponse](chemical_insights_api/models/htpp_category_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListHtppCategoryErrorBody](chemical_insights_api/errors/hazard_list_htpp_category_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_htpp_feature(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[HtppFeatureListResponse, HazardListHtppFeatureErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full HTPP feature records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_htpp.with_raw_response.hazard_list_htpp_feature()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type HtppFeatureListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListHtppFeatureErrorBody
```

**Async**

```python
result = await async_client.hazard_htpp.with_raw_response.hazard_list_htpp_feature()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type HtppFeatureListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListHtppFeatureErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[HtppFeatureListResponse](chemical_insights_api/models/htpp_feature_list_response.py), [HazardListHtppFeatureErrorBody](chemical_insights_api/errors/hazard_list_htpp_feature_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[HtppFeatureListResponse](chemical_insights_api/models/htpp_feature_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListHtppFeatureErrorBody](chemical_insights_api/errors/hazard_list_htpp_feature_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_htpp_pod(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[HtppPodListResponse, HazardListHtppPodErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full HTPP POD records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_htpp.with_raw_response.hazard_list_htpp_pod()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type HtppPodListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListHtppPodErrorBody
```

**Async**

```python
result = await async_client.hazard_htpp.with_raw_response.hazard_list_htpp_pod()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type HtppPodListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListHtppPodErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[HtppPodListResponse](chemical_insights_api/models/htpp_pod_list_response.py), [HazardListHtppPodErrorBody](chemical_insights_api/errors/hazard_list_htpp_pod_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[HtppPodListResponse](chemical_insights_api/models/htpp_pod_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListHtppPodErrorBody](chemical_insights_api/errors/hazard_list_htpp_pod_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_htpp_category_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HtppCategoryResponse], HazardSearchHtppCategoryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTPP category records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_htpp.with_raw_response.hazard_search_htpp_category_by_cichem_id("CICHEM010365120")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HtppCategoryResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchHtppCategoryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_htpp.with_raw_response.hazard_search_htpp_category_by_cichem_id("CICHEM010365120")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HtppCategoryResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchHtppCategoryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Unique Chemical ID |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HtppCategoryResponse](chemical_insights_api/models/htpp_category_response.py)&#93;, [HazardSearchHtppCategoryByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_htpp_category_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HtppCategoryResponse](chemical_insights_api/models/htpp_category_response.py)&#93;</code> -- List of HTPP category records

**On `Failure`**: `error` is <code>[HazardSearchHtppCategoryByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_htpp_category_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_htpp_feature_by_cichem_id(cichem_id: str, *, projection: HtppFeatureProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HtppFeatureProjectionResponse], HazardSearchHtppFeatureByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTPP feature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_htpp.with_raw_response.hazard_search_htpp_feature_by_cichem_id("CICHEM010365120")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HtppFeatureProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchHtppFeatureByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_htpp.with_raw_response.hazard_search_htpp_feature_by_cichem_id("CICHEM010365120")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HtppFeatureProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchHtppFeatureByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Unique Chemical ID |
| <code>projection</code> | <code>[HtppFeatureProjectionOrStr](chemical_insights_api/models/enums/htpp_feature_projection.py) \| None</code> | Response projection: detail (default) or cipher-htpp-feature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HtppFeatureProjectionResponse](chemical_insights_api/models/unions/htpp_feature_projection_response.py)&#93;, [HazardSearchHtppFeatureByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_htpp_feature_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HtppFeatureProjectionResponse](chemical_insights_api/models/unions/htpp_feature_projection_response.py)&#93;</code> -- List of HTPP feature records

**On `Failure`**: `error` is <code>[HazardSearchHtppFeatureByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_htpp_feature_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_htpp_pod_by_cichem_id(cichem_id: str, *, projection: HtppPodProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HtppPodProjectionResponse], HazardSearchHtppPodByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTPP POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_htpp.with_raw_response.hazard_search_htpp_pod_by_cichem_id("CICHEM010365120")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HtppPodProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchHtppPodByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_htpp.with_raw_response.hazard_search_htpp_pod_by_cichem_id("CICHEM010365120")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HtppPodProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchHtppPodByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Unique Chemical ID |
| <code>projection</code> | <code>[HtppPodProjectionOrStr](chemical_insights_api/models/enums/htpp_pod_projection.py) \| None</code> | Response projection: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HtppPodProjectionResponse](chemical_insights_api/models/unions/htpp_pod_projection_response.py)&#93;, [HazardSearchHtppPodByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_htpp_pod_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HtppPodProjectionResponse](chemical_insights_api/models/unions/htpp_pod_projection_response.py)&#93;</code> -- List of HTPP POD records

**On `Failure`**: `error` is <code>[HazardSearchHtppPodByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_htpp_pod_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## HazardHttr

> Source: [HazardHttr](chemical_insights_api/apis/hazard_httr.py)

<details>
<summary><code>def hazard_batch_search_httr_pod_by_cichem_id(body: HttrPodBatchRequest | HttrPodBatchRequestDict, *, projection: HttrPodProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HttrPodProjectionResponse], HazardBatchSearchHttrPodByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTTR POD records for a batch of Chemical Insights Unique Chemical IDs.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_httr.with_raw_response.hazard_batch_search_httr_pod_by_cichem_id(
    HttrPodBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]), projection=HttrPodProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttrPodProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchHttrPodByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_httr.with_raw_response.hazard_batch_search_httr_pod_by_cichem_id(
    HttrPodBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]), projection=HttrPodProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttrPodProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchHttrPodByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[HttrPodBatchRequest](chemical_insights_api/models/httr_pod_batch_request.py) \| [HttrPodBatchRequestDict](chemical_insights_api/models/httr_pod_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>projection</code> | <code>[HttrPodProjectionOrStr](chemical_insights_api/models/enums/httr_pod_projection.py) \| None</code> | Response projection. Allowed values: detail (default) or cipher-httr-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HttrPodProjectionResponse](chemical_insights_api/models/unions/httr_pod_projection_response.py)&#93;, [HazardBatchSearchHttrPodByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_httr_pod_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HttrPodProjectionResponse](chemical_insights_api/models/unions/httr_pod_projection_response.py)&#93;</code> -- List of HTTR POD records

**On `Failure`**: `error` is <code>[HazardBatchSearchHttrPodByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_httr_pod_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_batch_search_httr_signature_by_cichem_id(body: HttrSignatureBatchRequest | HttrSignatureBatchRequestDict, *, projection: HttrSignatureProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HttrSignatureProjectionResponse], HazardBatchSearchHttrSignatureByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTTR signature records for a batch of Chemical Insights Unique Chemical IDs. The 'cipher-httr-signature' projection returns a wrapper with signatures and celltype nodes.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_httr.with_raw_response.hazard_batch_search_httr_signature_by_cichem_id(
    HttrSignatureBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=HttrSignatureProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttrSignatureProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchHttrSignatureByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_httr.with_raw_response.hazard_batch_search_httr_signature_by_cichem_id(
    HttrSignatureBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=HttrSignatureProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttrSignatureProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchHttrSignatureByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[HttrSignatureBatchRequest](chemical_insights_api/models/httr_signature_batch_request.py) \| [HttrSignatureBatchRequestDict](chemical_insights_api/models/httr_signature_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>projection</code> | <code>[HttrSignatureProjectionOrStr](chemical_insights_api/models/enums/httr_signature_projection.py) \| None</code> | Response projection. Allowed values: detail (default) or cipher-httr-signature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HttrSignatureProjectionResponse](chemical_insights_api/models/unions/httr_signature_projection_response.py)&#93;, [HazardBatchSearchHttrSignatureByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_httr_signature_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HttrSignatureProjectionResponse](chemical_insights_api/models/unions/httr_signature_projection_response.py)&#93;</code> -- List of HTTR signature records or wrapper object for cipher-httr-signature projection

**On `Failure`**: `error` is <code>[HazardBatchSearchHttrSignatureByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_httr_signature_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_httr_pod(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[HttrPodListResponse, HazardListHttrPodErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full HTTR POD records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_httr.with_raw_response.hazard_list_httr_pod()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type HttrPodListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListHttrPodErrorBody
```

**Async**

```python
result = await async_client.hazard_httr.with_raw_response.hazard_list_httr_pod()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type HttrPodListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListHttrPodErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[HttrPodListResponse](chemical_insights_api/models/httr_pod_list_response.py), [HazardListHttrPodErrorBody](chemical_insights_api/errors/hazard_list_httr_pod_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[HttrPodListResponse](chemical_insights_api/models/httr_pod_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListHttrPodErrorBody](chemical_insights_api/errors/hazard_list_httr_pod_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_httr_signature(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[HttrSignatureListResponse, HazardListHttrSignatureErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full HTTR signature records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_httr.with_raw_response.hazard_list_httr_signature()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type HttrSignatureListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListHttrSignatureErrorBody
```

**Async**

```python
result = await async_client.hazard_httr.with_raw_response.hazard_list_httr_signature()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type HttrSignatureListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListHttrSignatureErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[HttrSignatureListResponse](chemical_insights_api/models/httr_signature_list_response.py), [HazardListHttrSignatureErrorBody](chemical_insights_api/errors/hazard_list_httr_signature_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[HttrSignatureListResponse](chemical_insights_api/models/httr_signature_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListHttrSignatureErrorBody](chemical_insights_api/errors/hazard_list_httr_signature_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_httr_pod_by_cichem_id(cichem_id: str, *, projection: HttrPodProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HttrPodProjectionResponse], HazardSearchHttrPodByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTTR POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_httr.with_raw_response.hazard_search_httr_pod_by_cichem_id("CICHEM010365120")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttrPodProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchHttrPodByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_httr.with_raw_response.hazard_search_httr_pod_by_cichem_id("CICHEM010365120")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttrPodProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchHttrPodByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Unique Chemical ID |
| <code>projection</code> | <code>[HttrPodProjectionOrStr](chemical_insights_api/models/enums/httr_pod_projection.py) \| None</code> | Response projection: detail (default) or cipher-httr-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HttrPodProjectionResponse](chemical_insights_api/models/unions/httr_pod_projection_response.py)&#93;, [HazardSearchHttrPodByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_httr_pod_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HttrPodProjectionResponse](chemical_insights_api/models/unions/httr_pod_projection_response.py)&#93;</code> -- List of HTTR POD records

**On `Failure`**: `error` is <code>[HazardSearchHttrPodByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_httr_pod_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_httr_signature_by_cichem_id(cichem_id: str, *, projection: HttrSignatureProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HttrSignatureProjectionResponse], HazardSearchHttrSignatureByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns HTTR signature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_httr.with_raw_response.hazard_search_httr_signature_by_cichem_id("CICHEM010365120")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttrSignatureProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchHttrSignatureByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_httr.with_raw_response.hazard_search_httr_signature_by_cichem_id("CICHEM010365120")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HttrSignatureProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchHttrSignatureByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Unique Chemical ID |
| <code>projection</code> | <code>[HttrSignatureProjectionOrStr](chemical_insights_api/models/enums/httr_signature_projection.py) \| None</code> | Response projection: detail (default) or cipher-httr-signature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HttrSignatureProjectionResponse](chemical_insights_api/models/unions/httr_signature_projection_response.py)&#93;, [HazardSearchHttrSignatureByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_httr_signature_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HttrSignatureProjectionResponse](chemical_insights_api/models/unions/httr_signature_projection_response.py)&#93;</code> -- List of HTTR signature records

**On `Failure`**: `error` is <code>[HazardSearchHttrSignatureByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_httr_signature_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## HazardInVivo

> Source: [HazardInVivo](chemical_insights_api/apis/hazard_in_vivo.py)

<details>
<summary><code>def hazard_batch_search_in_vivo_summary_by_cichem_id(body: InVivoSummaryBatchByCichemIdRequest | InVivoSummaryBatchByCichemIdRequestDict, *, projection: InVivoSummaryProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[InVivoSummaryLookupProjectionResponse, HazardBatchSearchInVivoSummaryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all matching in vivo records for a batch of Chemical Insights Unique Chemical IDs using the selected projection, without pagination or sorting.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_in_vivo.with_raw_response.hazard_batch_search_in_vivo_summary_by_cichem_id(
    InVivoSummaryBatchByCichemIdRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=InVivoSummaryProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type InVivoSummaryLookupProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchInVivoSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_in_vivo.with_raw_response.hazard_batch_search_in_vivo_summary_by_cichem_id(
    InVivoSummaryBatchByCichemIdRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=InVivoSummaryProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type InVivoSummaryLookupProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchInVivoSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[InVivoSummaryBatchByCichemIdRequest](chemical_insights_api/models/in_vivo_summary_batch_by_cichem_id_request.py) \| [InVivoSummaryBatchByCichemIdRequestDict](chemical_insights_api/models/in_vivo_summary_batch_by_cichem_id_request.py)</code> | Batch lookup request by cichem_id values |
| <code>projection</code> | <code>[InVivoSummaryProjectionOrStr](chemical_insights_api/models/enums/in_vivo_summary_projection.py) \| None</code> | Response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[InVivoSummaryLookupProjectionResponse](chemical_insights_api/models/unions/in_vivo_summary_lookup_projection_response.py), [HazardBatchSearchInVivoSummaryByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_in_vivo_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[InVivoSummaryLookupProjectionResponse](chemical_insights_api/models/unions/in_vivo_summary_lookup_projection_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[HazardBatchSearchInVivoSummaryByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_in_vivo_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_in_vivo_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[InVivoSummaryListResponse, HazardListInVivoSummaryErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full in vivo summary records ordered by cichem_id and id using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_in_vivo.with_raw_response.hazard_list_in_vivo_summary()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type InVivoSummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListInVivoSummaryErrorBody
```

**Async**

```python
result = await async_client.hazard_in_vivo.with_raw_response.hazard_list_in_vivo_summary()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type InVivoSummaryListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListInVivoSummaryErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1-10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[InVivoSummaryListResponse](chemical_insights_api/models/in_vivo_summary_list_response.py), [HazardListInVivoSummaryErrorBody](chemical_insights_api/errors/hazard_list_in_vivo_summary_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[InVivoSummaryListResponse](chemical_insights_api/models/in_vivo_summary_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListInVivoSummaryErrorBody](chemical_insights_api/errors/hazard_list_in_vivo_summary_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_in_vivo_summary_by_cichem_id(cichem_id: str, *, projection: InVivoSummaryProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[InVivoSummaryLookupProjectionResponse, HazardSearchInVivoSummaryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all matching records for one Chemical Insights Unique Chemical ID using the selected projection, without pagination or sorting. The cipher-exec-summary projection returns its existing aggregated hierarchy.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_in_vivo.with_raw_response.hazard_search_in_vivo_summary_by_cichem_id("CICHEM000238485")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type InVivoSummaryLookupProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchInVivoSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_in_vivo.with_raw_response.hazard_search_in_vivo_summary_by_cichem_id(
    "CICHEM000238485"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type InVivoSummaryLookupProjectionResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchInVivoSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Unique Chemical ID |
| <code>projection</code> | <code>[InVivoSummaryProjectionOrStr](chemical_insights_api/models/enums/in_vivo_summary_projection.py) \| None</code> | Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[InVivoSummaryLookupProjectionResponse](chemical_insights_api/models/unions/in_vivo_summary_lookup_projection_response.py), [HazardSearchInVivoSummaryByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_in_vivo_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[InVivoSummaryLookupProjectionResponse](chemical_insights_api/models/unions/in_vivo_summary_lookup_projection_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[HazardSearchInVivoSummaryByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_in_vivo_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## HazardModelsSummary

> Source: [HazardModelsSummary](chemical_insights_api/apis/hazard_models_summary.py)

<details>
<summary><code>def hazard_search_models_exec_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[ModelsExecSummaryResponse], HazardSearchModelsExecSummaryByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns a fixed-shape executive summary (always 5 rows) indicating data presence and result classification for the following hazard models: ToxCast AR pathway model 2017, ToxCast ER pathway model 2017, OPERA COMPARA, OPERA CERAPP, and OPERA CATMoS. Each row's 'present' is 1 when a positive (bioactivity models) or reliable (structure-based models) result is found, otherwise 0.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_models_summary.with_raw_response.hazard_search_models_exec_summary_by_cichem_id(
    "CICHEM000249409"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ModelsExecSummaryResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchModelsExecSummaryByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_models_summary.with_raw_response.hazard_search_models_exec_summary_by_cichem_id(
    "CICHEM000249409"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ModelsExecSummaryResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchModelsExecSummaryByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical identifier |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[ModelsExecSummaryResponse](chemical_insights_api/models/models_exec_summary_response.py)&#93;, [HazardSearchModelsExecSummaryByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_models_exec_summary_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[ModelsExecSummaryResponse](chemical_insights_api/models/models_exec_summary_response.py)&#93;</code> -- Hazard models executive summary (always returns 5 rows)

**On `Failure`**: `error` is <code>[HazardSearchModelsExecSummaryByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_models_exec_summary_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## HazardOpera

> Source: [HazardOpera](chemical_insights_api/apis/hazard_opera.py)

<details>
<summary><code>def hazard_batch_search_opera_catmos_endpoint_by_cichem_id(body: OperaCatmosEndpointBatchRequest | OperaCatmosEndpointBatchRequestDict, *, projection: OperaCatmosEndpointProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[OperaCatmosEndpointProjectionResponse], HazardBatchSearchOperaCatmosEndpointByCichemIdErrorBody]</code></summary>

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

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_opera.with_raw_response.hazard_batch_search_opera_catmos_endpoint_by_cichem_id(
    OperaCatmosEndpointBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=OperaCatmosEndpointProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[OperaCatmosEndpointProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchOperaCatmosEndpointByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_opera.with_raw_response.hazard_batch_search_opera_catmos_endpoint_by_cichem_id(
    OperaCatmosEndpointBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=OperaCatmosEndpointProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[OperaCatmosEndpointProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchOperaCatmosEndpointByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[OperaCatmosEndpointBatchRequest](chemical_insights_api/models/opera_catmos_endpoint_batch_request.py) \| [OperaCatmosEndpointBatchRequestDict](chemical_insights_api/models/opera_catmos_endpoint_batch_request.py)</code> | Batch lookup request by cichem_id |
| <code>projection</code> | <code>[OperaCatmosEndpointProjectionOrStr](chemical_insights_api/models/enums/opera_catmos_endpoint_projection.py) \| None</code> | Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[OperaCatmosEndpointProjectionResponse](chemical_insights_api/models/unions/opera_catmos_endpoint_projection_response.py)&#93;, [HazardBatchSearchOperaCatmosEndpointByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_opera_catmos_endpoint_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[OperaCatmosEndpointProjectionResponse](chemical_insights_api/models/unions/opera_catmos_endpoint_projection_response.py)&#93;</code> -- List of OPERA CatMOS endpoint predictions for the given cichem_id values. Empty list when none found.

**On `Failure`**: `error` is <code>[HazardBatchSearchOperaCatmosEndpointByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_opera_catmos_endpoint_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(body: OperaCerappComparaEndpointBatchRequest | OperaCerappComparaEndpointBatchRequestDict, *, projection: OperaCerappComparaEndpointProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[OperaCerappComparaEndpointProjectionResponse], HazardBatchSearchOperaCerappComparaEndpointByCichemIdErrorBody]</code></summary>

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

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_opera.with_raw_response.hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(
    OperaCerappComparaEndpointBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=OperaCerappComparaEndpointProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[OperaCerappComparaEndpointProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchOperaCerappComparaEndpointByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_opera.with_raw_response.hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(
    OperaCerappComparaEndpointBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=OperaCerappComparaEndpointProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[OperaCerappComparaEndpointProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchOperaCerappComparaEndpointByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[OperaCerappComparaEndpointBatchRequest](chemical_insights_api/models/opera_cerapp_compara_endpoint_batch_request.py) \| [OperaCerappComparaEndpointBatchRequestDict](chemical_insights_api/models/opera_cerapp_compara_endpoint_batch_request.py)</code> | Batch lookup request by cichem_id |
| <code>projection</code> | <code>[OperaCerappComparaEndpointProjectionOrStr](chemical_insights_api/models/enums/opera_cerapp_compara_endpoint_projection.py) \| None</code> | Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[OperaCerappComparaEndpointProjectionResponse](chemical_insights_api/models/unions/opera_cerapp_compara_endpoint_projection_response.py)&#93;, [HazardBatchSearchOperaCerappComparaEndpointByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[OperaCerappComparaEndpointProjectionResponse](chemical_insights_api/models/unions/opera_cerapp_compara_endpoint_projection_response.py)&#93;</code> -- List of OPERA CERAPP/CoMPARA endpoint predictions for the given cichem_id values. Empty list when none found.

**On `Failure`**: `error` is <code>[HazardBatchSearchOperaCerappComparaEndpointByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_opera_catmos_endpoint(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[OperaCatmosEndpointListResponse, HazardListOperaCatmosEndpointErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_opera.with_raw_response.hazard_list_opera_catmos_endpoint()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type OperaCatmosEndpointListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListOperaCatmosEndpointErrorBody
```

**Async**

```python
result = await async_client.hazard_opera.with_raw_response.hazard_list_opera_catmos_endpoint()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type OperaCatmosEndpointListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListOperaCatmosEndpointErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[OperaCatmosEndpointListResponse](chemical_insights_api/models/opera_catmos_endpoint_list_response.py), [HazardListOperaCatmosEndpointErrorBody](chemical_insights_api/errors/hazard_list_opera_catmos_endpoint_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[OperaCatmosEndpointListResponse](chemical_insights_api/models/opera_catmos_endpoint_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListOperaCatmosEndpointErrorBody](chemical_insights_api/errors/hazard_list_opera_catmos_endpoint_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_opera_cerapp_compara_endpoint(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[OperaCerappComparaEndpointListResponse, HazardListOperaCerappComparaEndpointErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_opera.with_raw_response.hazard_list_opera_cerapp_compara_endpoint()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type OperaCerappComparaEndpointListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListOperaCerappComparaEndpointErrorBody
```

**Async**

```python
result = await async_client.hazard_opera.with_raw_response.hazard_list_opera_cerapp_compara_endpoint()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type OperaCerappComparaEndpointListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListOperaCerappComparaEndpointErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[OperaCerappComparaEndpointListResponse](chemical_insights_api/models/opera_cerapp_compara_endpoint_list_response.py), [HazardListOperaCerappComparaEndpointErrorBody](chemical_insights_api/errors/hazard_list_opera_cerapp_compara_endpoint_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[OperaCerappComparaEndpointListResponse](chemical_insights_api/models/opera_cerapp_compara_endpoint_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListOperaCerappComparaEndpointErrorBody](chemical_insights_api/errors/hazard_list_opera_cerapp_compara_endpoint_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_opera_catmos_endpoint_by_cichem_id(cichem_id: str, *, projection: OperaCatmosEndpointProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[OperaCatmosEndpointProjectionResponse], HazardSearchOperaCatmosEndpointByCichemIdErrorBody]</code></summary>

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

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_opera.with_raw_response.hazard_search_opera_catmos_endpoint_by_cichem_id(
    "CICHEM-001", projection=OperaCatmosEndpointProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[OperaCatmosEndpointProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchOperaCatmosEndpointByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_opera.with_raw_response.hazard_search_opera_catmos_endpoint_by_cichem_id(
    "CICHEM-001", projection=OperaCatmosEndpointProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[OperaCatmosEndpointProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchOperaCatmosEndpointByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical identifier (cichem_id) |
| <code>projection</code> | <code>[OperaCatmosEndpointProjectionOrStr](chemical_insights_api/models/enums/opera_catmos_endpoint_projection.py) \| None</code> | Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[OperaCatmosEndpointProjectionResponse](chemical_insights_api/models/unions/opera_catmos_endpoint_projection_response.py)&#93;, [HazardSearchOperaCatmosEndpointByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_opera_catmos_endpoint_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[OperaCatmosEndpointProjectionResponse](chemical_insights_api/models/unions/opera_catmos_endpoint_projection_response.py)&#93;</code> -- List of OPERA CatMOS endpoint predictions for the given cichem_id. Empty list when not found.

**On `Failure`**: `error` is <code>[HazardSearchOperaCatmosEndpointByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_opera_catmos_endpoint_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(cichem_id: str, *, projection: OperaCerappComparaEndpointProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[OperaCerappComparaEndpointProjectionResponse], HazardSearchOperaCerappComparaEndpointByCichemIdErrorBody]</code></summary>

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

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_opera.with_raw_response.hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(
    "CICHEM-001", projection=OperaCerappComparaEndpointProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[OperaCerappComparaEndpointProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchOperaCerappComparaEndpointByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_opera.with_raw_response.hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(
    "CICHEM-001", projection=OperaCerappComparaEndpointProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[OperaCerappComparaEndpointProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchOperaCerappComparaEndpointByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical identifier (cichem_id) |
| <code>projection</code> | <code>[OperaCerappComparaEndpointProjectionOrStr](chemical_insights_api/models/enums/opera_cerapp_compara_endpoint_projection.py) \| None</code> | Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[OperaCerappComparaEndpointProjectionResponse](chemical_insights_api/models/unions/opera_cerapp_compara_endpoint_projection_response.py)&#93;, [HazardSearchOperaCerappComparaEndpointByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_opera_cerapp_compara_endpoint_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[OperaCerappComparaEndpointProjectionResponse](chemical_insights_api/models/unions/opera_cerapp_compara_endpoint_projection_response.py)&#93;</code> -- List of OPERA CERAPP/CoMPARA endpoint predictions for the given cichem_id. Empty list when not found.

**On `Failure`**: `error` is <code>[HazardSearchOperaCerappComparaEndpointByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_opera_cerapp_compara_endpoint_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## HazardSkinSensitization

> Source: [HazardSkinSensitization](chemical_insights_api/apis/hazard_skin_sensitization.py)

<details>
<summary><code>def hazard_batch_search_skin_sensitization_by_cichem_id(body: SkinSensitizationByCichemIdBatchRequest | SkinSensitizationByCichemIdBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[SkinSensitizationSummarySearchResponse, HazardBatchSearchSkinSensitizationByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all skin sensitization records for a batch of Chemical Insights Unique Chemical IDs. Results have no guaranteed order.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_skin_sensitization.with_raw_response.hazard_batch_search_skin_sensitization_by_cichem_id(
    SkinSensitizationByCichemIdBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type SkinSensitizationSummarySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchSkinSensitizationByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_skin_sensitization.with_raw_response.hazard_batch_search_skin_sensitization_by_cichem_id(
    SkinSensitizationByCichemIdBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"])
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type SkinSensitizationSummarySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchSkinSensitizationByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[SkinSensitizationByCichemIdBatchRequest](chemical_insights_api/models/skin_sensitization_by_cichem_id_batch_request.py) \| [SkinSensitizationByCichemIdBatchRequestDict](chemical_insights_api/models/skin_sensitization_by_cichem_id_batch_request.py)</code> | Batch lookup request by cichem_id values |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[SkinSensitizationSummarySearchResponse](chemical_insights_api/models/skin_sensitization_summary_search_response.py), [HazardBatchSearchSkinSensitizationByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_skin_sensitization_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[SkinSensitizationSummarySearchResponse](chemical_insights_api/models/skin_sensitization_summary_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[HazardBatchSearchSkinSensitizationByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_skin_sensitization_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_skin_sensitization(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[SkinSensitizationListResponse, HazardListSkinSensitizationErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns skin sensitization records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_skin_sensitization.with_raw_response.hazard_list_skin_sensitization()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type SkinSensitizationListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListSkinSensitizationErrorBody
```

**Async**

```python
result = await async_client.hazard_skin_sensitization.with_raw_response.hazard_list_skin_sensitization()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type SkinSensitizationListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListSkinSensitizationErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[SkinSensitizationListResponse](chemical_insights_api/models/skin_sensitization_list_response.py), [HazardListSkinSensitizationErrorBody](chemical_insights_api/errors/hazard_list_skin_sensitization_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[SkinSensitizationListResponse](chemical_insights_api/models/skin_sensitization_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListSkinSensitizationErrorBody](chemical_insights_api/errors/hazard_list_skin_sensitization_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_skin_sensitization(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all skin sensitization records filtered by cichem_id. Results have no guaranteed order.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_skin_sensitization.with_raw_response.hazard_search_skin_sensitization("CICHEM000278713")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type SkinSensitizationSummarySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchSkinSensitizationErrorBody
```

**Async**

```python
result = await async_client.hazard_skin_sensitization.with_raw_response.hazard_search_skin_sensitization(
    "CICHEM000278713"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type SkinSensitizationSummarySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchSkinSensitizationErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Unique Chemical ID |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[SkinSensitizationSummarySearchResponse](chemical_insights_api/models/skin_sensitization_summary_search_response.py), [HazardSearchSkinSensitizationErrorBody](chemical_insights_api/errors/hazard_search_skin_sensitization_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[SkinSensitizationSummarySearchResponse](chemical_insights_api/models/skin_sensitization_summary_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[HazardSearchSkinSensitizationErrorBody](chemical_insights_api/errors/hazard_search_skin_sensitization_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_skin_sensitization_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all skin sensitization records for one Chemical Insights Unique Chemical ID. Results have no guaranteed order. Empty matches return data=[].

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_skin_sensitization.with_raw_response.hazard_search_skin_sensitization_by_cichem_id(
    "CICHEM000278713"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type SkinSensitizationSummarySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchSkinSensitizationByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_skin_sensitization.with_raw_response.hazard_search_skin_sensitization_by_cichem_id(
    "CICHEM000278713"
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type SkinSensitizationSummarySearchResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchSkinSensitizationByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | Chemical Insights Unique Chemical ID |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[SkinSensitizationSummarySearchResponse](chemical_insights_api/models/skin_sensitization_summary_search_response.py), [HazardSearchSkinSensitizationByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_skin_sensitization_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[SkinSensitizationSummarySearchResponse](chemical_insights_api/models/skin_sensitization_summary_search_response.py)</code> -- Search result wrapper with data, total, and suggestions

**On `Failure`**: `error` is <code>[HazardSearchSkinSensitizationByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_skin_sensitization_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## HazardToxCast

> Source: [HazardToxCast](chemical_insights_api/apis/hazard_tox_cast.py)

<details>
<summary><code>def hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(body: ToxcastArPathwayModelBatchRequest | ToxcastArPathwayModelBatchRequestDict, *, projection: ToxcastArPathwayModelProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[ToxcastArPathwayModelProjectionResponse], HazardBatchSearchToxcastArPathwayModelByCichemIdErrorBody]</code></summary>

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

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_tox_cast.with_raw_response.hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(
    ToxcastArPathwayModelBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=ToxcastArPathwayModelProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ToxcastArPathwayModelProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchToxcastArPathwayModelByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_tox_cast.with_raw_response.hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(
    ToxcastArPathwayModelBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=ToxcastArPathwayModelProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ToxcastArPathwayModelProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchToxcastArPathwayModelByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ToxcastArPathwayModelBatchRequest](chemical_insights_api/models/toxcast_ar_pathway_model_batch_request.py) \| [ToxcastArPathwayModelBatchRequestDict](chemical_insights_api/models/toxcast_ar_pathway_model_batch_request.py)</code> | Batch request containing CIChem IDs |
| <code>projection</code> | <code>[ToxcastArPathwayModelProjectionOrStr](chemical_insights_api/models/enums/toxcast_ar_pathway_model_projection.py) \| None</code> | Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[ToxcastArPathwayModelProjectionResponse](chemical_insights_api/models/unions/toxcast_ar_pathway_model_projection_response.py)&#93;, [HazardBatchSearchToxcastArPathwayModelByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[ToxcastArPathwayModelProjectionResponse](chemical_insights_api/models/unions/toxcast_ar_pathway_model_projection_response.py)&#93;</code> -- Successful retrieval

**On `Failure`**: `error` is <code>[HazardBatchSearchToxcastArPathwayModelByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(body: ToxcastErPathwayModelBatchRequest | ToxcastErPathwayModelBatchRequestDict, *, projection: ToxcastErPathwayModelProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[ToxcastErPathwayModelProjectionResponse], HazardBatchSearchToxcastErPathwayModelByCichemIdErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns ToxCast estrogen receptor pathway model predictions for multiple CIChem identifiers. Supports optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-er. Maximum batch size is 1000.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_tox_cast.with_raw_response.hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(
    ToxcastErPathwayModelBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=ToxcastErPathwayModelProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ToxcastErPathwayModelProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchToxcastErPathwayModelByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_tox_cast.with_raw_response.hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(
    ToxcastErPathwayModelBatchRequest(cichem_ids=["CICHEM000206011", "CICHEM000204495"]),
    projection=ToxcastErPathwayModelProjection.DETAIL,
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ToxcastErPathwayModelProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardBatchSearchToxcastErPathwayModelByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ToxcastErPathwayModelBatchRequest](chemical_insights_api/models/toxcast_er_pathway_model_batch_request.py) \| [ToxcastErPathwayModelBatchRequestDict](chemical_insights_api/models/toxcast_er_pathway_model_batch_request.py)</code> | Batch request containing CIChem IDs |
| <code>projection</code> | <code>[ToxcastErPathwayModelProjectionOrStr](chemical_insights_api/models/enums/toxcast_er_pathway_model_projection.py) \| None</code> | Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[ToxcastErPathwayModelProjectionResponse](chemical_insights_api/models/unions/toxcast_er_pathway_model_projection_response.py)&#93;, [HazardBatchSearchToxcastErPathwayModelByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_toxcast_er_pathway_model_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[ToxcastErPathwayModelProjectionResponse](chemical_insights_api/models/unions/toxcast_er_pathway_model_projection_response.py)&#93;</code> -- Successful retrieval

**On `Failure`**: `error` is <code>[HazardBatchSearchToxcastErPathwayModelByCichemIdErrorBody](chemical_insights_api/errors/hazard_batch_search_toxcast_er_pathway_model_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_toxcast_ar_pathway_model(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ToxcastArPathwayModelListResponse, HazardListToxcastArPathwayModelErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_tox_cast.with_raw_response.hazard_list_toxcast_ar_pathway_model()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ToxcastArPathwayModelListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListToxcastArPathwayModelErrorBody
```

**Async**

```python
result = await async_client.hazard_tox_cast.with_raw_response.hazard_list_toxcast_ar_pathway_model()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ToxcastArPathwayModelListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListToxcastArPathwayModelErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ToxcastArPathwayModelListResponse](chemical_insights_api/models/toxcast_ar_pathway_model_list_response.py), [HazardListToxcastArPathwayModelErrorBody](chemical_insights_api/errors/hazard_list_toxcast_ar_pathway_model_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ToxcastArPathwayModelListResponse](chemical_insights_api/models/toxcast_ar_pathway_model_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListToxcastArPathwayModelErrorBody](chemical_insights_api/errors/hazard_list_toxcast_ar_pathway_model_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_list_toxcast_er_pathway_model(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ToxcastErPathwayModelListResponse, HazardListToxcastErPathwayModelErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_tox_cast.with_raw_response.hazard_list_toxcast_er_pathway_model()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ToxcastErPathwayModelListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListToxcastErPathwayModelErrorBody
```

**Async**

```python
result = await async_client.hazard_tox_cast.with_raw_response.hazard_list_toxcast_er_pathway_model()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ToxcastErPathwayModelListResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardListToxcastErPathwayModelErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>limit</code> | <code>int \| None</code> | Maximum records per page (1–10000; default 1000)<br>**Default**: <code>1000</code> |
| <code>next_cursor</code> | <code>str \| None</code> | Opaque cursor returned by the preceding page<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ToxcastErPathwayModelListResponse](chemical_insights_api/models/toxcast_er_pathway_model_list_response.py), [HazardListToxcastErPathwayModelErrorBody](chemical_insights_api/errors/hazard_list_toxcast_er_pathway_model_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ToxcastErPathwayModelListResponse](chemical_insights_api/models/toxcast_er_pathway_model_list_response.py)</code> -- Page of records; nextCursor is null on the last page

**On `Failure`**: `error` is <code>[HazardListToxcastErPathwayModelErrorBody](chemical_insights_api/errors/hazard_list_toxcast_er_pathway_model_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_toxcast_ar_pathway_model_by_cichem_id(cichem_id: str, *, projection: ToxcastArPathwayModelProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[ToxcastArPathwayModelProjectionResponse], HazardSearchToxcastArPathwayModelByCichemIdErrorBody]</code></summary>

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

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_tox_cast.with_raw_response.hazard_search_toxcast_ar_pathway_model_by_cichem_id(
    "CICHEM_12345", projection=ToxcastArPathwayModelProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ToxcastArPathwayModelProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchToxcastArPathwayModelByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_tox_cast.with_raw_response.hazard_search_toxcast_ar_pathway_model_by_cichem_id(
    "CICHEM_12345", projection=ToxcastArPathwayModelProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ToxcastArPathwayModelProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchToxcastArPathwayModelByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem chemical identifier |
| <code>projection</code> | <code>[ToxcastArPathwayModelProjectionOrStr](chemical_insights_api/models/enums/toxcast_ar_pathway_model_projection.py) \| None</code> | Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[ToxcastArPathwayModelProjectionResponse](chemical_insights_api/models/unions/toxcast_ar_pathway_model_projection_response.py)&#93;, [HazardSearchToxcastArPathwayModelByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_toxcast_ar_pathway_model_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[ToxcastArPathwayModelProjectionResponse](chemical_insights_api/models/unions/toxcast_ar_pathway_model_projection_response.py)&#93;</code> -- Successful retrieval

**On `Failure`**: `error` is <code>[HazardSearchToxcastArPathwayModelByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_toxcast_ar_pathway_model_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def hazard_search_toxcast_er_pathway_model_by_cichem_id(cichem_id: str, *, projection: ToxcastErPathwayModelProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[ToxcastErPathwayModelProjectionResponse], HazardSearchToxcastErPathwayModelByCichemIdErrorBody]</code></summary>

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

### Usage

<dl>
<dd>

**Sync**

```python
result = client.hazard_tox_cast.with_raw_response.hazard_search_toxcast_er_pathway_model_by_cichem_id(
    "CICHEM_12345", projection=ToxcastErPathwayModelProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ToxcastErPathwayModelProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchToxcastErPathwayModelByCichemIdErrorBody
```

**Async**

```python
result = await async_client.hazard_tox_cast.with_raw_response.hazard_search_toxcast_er_pathway_model_by_cichem_id(
    "CICHEM_12345", projection=ToxcastErPathwayModelProjection.DETAIL
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[ToxcastErPathwayModelProjectionResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type HazardSearchToxcastErPathwayModelByCichemIdErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>cichem_id</code> | <code>str</code> | CIChem chemical identifier |
| <code>projection</code> | <code>[ToxcastErPathwayModelProjectionOrStr](chemical_insights_api/models/enums/toxcast_er_pathway_model_projection.py) \| None</code> | Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.<br>**Default**: <code>None</code> |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[ToxcastErPathwayModelProjectionResponse](chemical_insights_api/models/unions/toxcast_er_pathway_model_projection_response.py)&#93;, [HazardSearchToxcastErPathwayModelByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_toxcast_er_pathway_model_by_cichem_id_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[ToxcastErPathwayModelProjectionResponse](chemical_insights_api/models/unions/toxcast_er_pathway_model_projection_response.py)&#93;</code> -- Successful retrieval

**On `Failure`**: `error` is <code>[HazardSearchToxcastErPathwayModelByCichemIdErrorBody](chemical_insights_api/errors/hazard_search_toxcast_er_pathway_model_by_cichem_id_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## PlatformApiKeys

> Source: [PlatformApiKeys](chemical_insights_api/apis/platform_api_keys.py)

<details>
<summary><code>def request_api_key(body: ApiKeyRequest | ApiKeyRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[ApiKeyRequestResponse, RequestApiKeyErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Records a request in ci_api.api_keys with status submitted. An administrator reviews the request and approves it. The key is never returned by this endpoint. Only one request is accepted per email address. This endpoint does not require an API key.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.platform_api_keys.with_raw_response.request_api_key(ApiKeyRequest())
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ApiKeyRequestResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type RequestApiKeyErrorBody
```

**Async**

```python
result = await async_client.platform_api_keys.with_raw_response.request_api_key(ApiKeyRequest())
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type ApiKeyRequestResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type RequestApiKeyErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[ApiKeyRequest](chemical_insights_api/models/api_key_request.py) \| [ApiKeyRequestDict](chemical_insights_api/models/api_key_request.py)</code> | Requester details. |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[ApiKeyRequestResponse](chemical_insights_api/models/api_key_request_response.py), [RequestApiKeyErrorBody](chemical_insights_api/errors/request_api_key_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[ApiKeyRequestResponse](chemical_insights_api/models/api_key_request_response.py)</code> -- Request recorded.

**On `Failure`**: `error` is <code>[RequestApiKeyErrorBody](chemical_insights_api/errors/request_api_key_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 409, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

## PlatformUiConfig

> Source: [PlatformUiConfig](chemical_insights_api/apis/platform_ui_config.py)

<details>
<summary><code>def create_columns(grid_key: str, body: list[GridColumnConfigRequest | GridColumnConfigRequestDict], *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[GridColumnCreatedResponse], CreateColumnsErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Creates column definitions in ui.ui_grid_column for the given grid. Accepts a non-empty array of column definitions. All columns are validated before any are inserted (all-or-nothing). fieldName, displayOrder, and rowGroupIndex must be unique within the submitted array and across existing columns.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.platform_ui_config.with_raw_response.create_columns("study-results", [GridColumnConfigRequest()])
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[GridColumnCreatedResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type CreateColumnsErrorBody
```

**Async**

```python
result = await async_client.platform_ui_config.with_raw_response.create_columns(
    "study-results", [GridColumnConfigRequest()]
)
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[GridColumnCreatedResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type CreateColumnsErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>grid_key</code> | <code>str</code> | Unique logical identifier for the parent grid. |
| <code>body</code> | <code>list&#91;[GridColumnConfigRequest](chemical_insights_api/models/grid_column_config_request.py) \| [GridColumnConfigRequestDict](chemical_insights_api/models/grid_column_config_request.py)&#93;</code> | Non-empty array of column definitions to create. |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[GridColumnCreatedResponse](chemical_insights_api/models/grid_column_created_response.py)&#93;, [CreateColumnsErrorBody](chemical_insights_api/errors/create_columns_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[GridColumnCreatedResponse](chemical_insights_api/models/grid_column_created_response.py)&#93;</code> -- All columns created successfully.

**On `Failure`**: `error` is <code>[CreateColumnsErrorBody](chemical_insights_api/errors/create_columns_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 404, 409, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def create_grid(body: GridConfigRequest | GridConfigRequestDict, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[GridConfigResponse, CreateGridErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Creates a new grid record in ui.ui_grid. Returns the created grid with an empty columns list.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.platform_ui_config.with_raw_response.create_grid(GridConfigRequest())
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type GridConfigResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type CreateGridErrorBody
```

**Async**

```python
result = await async_client.platform_ui_config.with_raw_response.create_grid(GridConfigRequest())
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type GridConfigResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type CreateGridErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>body</code> | <code>[GridConfigRequest](chemical_insights_api/models/grid_config_request.py) \| [GridConfigRequestDict](chemical_insights_api/models/grid_config_request.py)</code> | Grid configuration to create. |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[GridConfigResponse](chemical_insights_api/models/grid_config_response.py), [CreateGridErrorBody](chemical_insights_api/errors/create_grid_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[GridConfigResponse](chemical_insights_api/models/grid_config_response.py)</code> -- Grid created successfully.

**On `Failure`**: `error` is <code>[CreateGridErrorBody](chemical_insights_api/errors/create_grid_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 409, 413, 415, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def get_all_help_content(*, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[HelpContentResponse], GetAllHelpContentErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all help content records from ui.ui_help_content, ordered by lookup_key. The frontend loads this at startup and resolves tooltip or panel help by lookupKey. Returns an empty array when no records are configured.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.platform_ui_config.with_raw_response.get_all_help_content()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HelpContentResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type GetAllHelpContentErrorBody
```

**Async**

```python
result = await async_client.platform_ui_config.with_raw_response.get_all_help_content()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[HelpContentResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type GetAllHelpContentErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[HelpContentResponse](chemical_insights_api/models/help_content_response.py)&#93;, [GetAllHelpContentErrorBody](chemical_insights_api/errors/get_all_help_content_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[HelpContentResponse](chemical_insights_api/models/help_content_response.py)&#93;</code> -- Successful response. Returns all help content records, or an empty array when none are configured.

**On `Failure`**: `error` is <code>[GetAllHelpContentErrorBody](chemical_insights_api/errors/get_all_help_content_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def get_all_link_specs(*, request_options: RequestOptionsOrDict | None = None) -> ApiResult[list[LinkSpecResponse], GetAllLinkSpecsErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns all active link specifications from ui.ui_link_spec, ordered by link_key. Only rows where is_active = true are returned. The frontend loads this at startup and resolves link behavior by linkKey. Returns an empty array when no active records are configured.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.platform_ui_config.with_raw_response.get_all_link_specs()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[LinkSpecResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type GetAllLinkSpecsErrorBody
```

**Async**

```python
result = await async_client.platform_ui_config.with_raw_response.get_all_link_specs()
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type list[LinkSpecResponse]
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type GetAllLinkSpecsErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;list&#91;[LinkSpecResponse](chemical_insights_api/models/link_spec_response.py)&#93;, [GetAllLinkSpecsErrorBody](chemical_insights_api/errors/get_all_link_specs_error.py)&#93;</code>

**On `Success`**: `payload` is <code>list&#91;[LinkSpecResponse](chemical_insights_api/models/link_spec_response.py)&#93;</code> -- Successful response. Returns active link specs ordered by linkKey, or an empty array when none are active.

**On `Failure`**: `error` is <code>[GetAllLinkSpecsErrorBody](chemical_insights_api/errors/get_all_link_specs_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>def get_by_grid_key(grid_key: str, *, request_options: RequestOptionsOrDict | None = None) -> ApiResult[GridConfigResponse, GetByGridKeyErrorBody]</code></summary>

<dl>
<dd>

### Description

<dl>
<dd>

Returns the grid configuration including ordered active column definitions for the given unique grid key. Only active grids and active columns are returned. Columns are ordered by display order. When detailGridKey is set, the detail grid is loaded and included one level deep.

</dd>
</dl>

### Usage

<dl>
<dd>

**Sync**

```python
result = client.platform_ui_config.with_raw_response.get_by_grid_key("traditional-toxicity-results")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type GridConfigResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type GetByGridKeyErrorBody
```

**Async**

```python
result = await async_client.platform_ui_config.with_raw_response.get_by_grid_key("traditional-toxicity-results")
match result:
    case Success(payload=payload):
        ...  # TODO: Handle 'payload' of type GridConfigResponse
    case Failure(error=error):
        ...  # TODO: Handle 'error' of type GetByGridKeyErrorBody
```

</dd>
</dl>

### Parameters

<dl>
<dd>

| Name | Type | Description |
| --- | --- | --- |
| <code>grid_key</code> | <code>str</code> | Unique logical identifier for the grid (ui_grid.grid_key). |
| <code>request_options</code> | <code>[RequestOptionsOrDict](chemical_insights_api/core/request_options.py) \| None</code> | Per-call overrides for this one request, such as a timeout, extra headers, or its retry count and statuses. |

</dd>
</dl>

### Response

<dl>
<dd>

**Returns**: <code>[ApiResult](chemical_insights_api/core/results.py)&#91;[GridConfigResponse](chemical_insights_api/models/grid_config_response.py), [GetByGridKeyErrorBody](chemical_insights_api/errors/get_by_grid_key_error.py)&#93;</code>

**On `Success`**: `payload` is <code>[GridConfigResponse](chemical_insights_api/models/grid_config_response.py)</code> -- Successful response. Returns the grid config, or an empty body when no active grid matches the key.

**On `Failure`**: `error` is <code>[GetByGridKeyErrorBody](chemical_insights_api/errors/get_by_grid_key_error.py)</code>

Mapped in first-match order -- an earlier row wins over a later range that also covers the status:

| Status | `error` is |
| --- | --- |
| 400, 500 | <code>[ProblemDetail](chemical_insights_api/models/problem_detail.py)</code> |
| anything unmapped | <code>[RawError](chemical_insights_api/core/results.py)</code> |

</dd>
</dl>

</dd>
</dl>

</details>

