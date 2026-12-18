# Reference

Every operation below is shown in its throwing form. On an error status it throws `ApiException<TError>` — the status code, headers, content type and the operation's error type, `RawError` (the raw body) when the spec declares none — and every operation's `…AsResult` sibling returns `ApiResult<TResponse, TError>` instead. A request that produces no usable response surfaces as `SdkConnectionException` or `SdkTimeoutException`, a body that does not match the documented response type as `ResponseDeserializationException`, and a required credential that is not configured, or one that cannot be applied, as `AuthSchemeException`; all of them derive from `SdkException` and name the failed call. See [README → Error Handling](README.md#error-handling).

Every operation also takes an optional `RequestOptions`, after its request record when it has one. It changes the timeout, the number of retries, the headers, the log level or the hooks for that one call. See [README → Per-request options](README.md#per-request-options).

> Source: [ChemicalInsightsApiClient](src/ChemicalInsightsApi/ChemicalInsightsApiClient.cs)

## ChemicalCollections

> Source: [ChemicalCollections](src/ChemicalInsightsApi/Api/ChemicalCollections.cs)

<details>
<summary><code>Task&lt;ChemicalCollectionFullResponse&gt; ChemicalBatchSearchCollectionById(ChemicalBatchSearchCollectionByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalCollections.ChemicalBatchSearchCollectionById(
        new ChemicalBatchSearchCollectionByIdRequest { Body = new ChemicalCollectionByIdRequest() });
    // TODO: Handle 'response' of type ChemicalCollectionFullResponse
}
catch (ApiException<ChemicalBatchSearchCollectionByIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalCollections.ChemicalBatchSearchCollectionByIdAsResult(
    new ChemicalBatchSearchCollectionByIdRequest { Body = new ChemicalCollectionByIdRequest() });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ChemicalCollectionFullResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalBatchSearchCollectionByIdRequest](src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalBatchSearchCollectionByIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ChemicalCollectionFullResponse](src/ChemicalInsightsApi/Models/ChemicalCollectionFullResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalBatchSearchCollectionByIdError](src/ChemicalInsightsApi/Errors/ChemicalBatchSearchCollectionByIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByIdError&gt;&gt; ChemicalBatchSearchCollectionByIdAsResult(ChemicalBatchSearchCollectionByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ChemicalCollectionFullResponse&gt; ChemicalBatchSearchCollectionByName(ChemicalBatchSearchCollectionByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalCollections.ChemicalBatchSearchCollectionByName(
        new ChemicalBatchSearchCollectionByNameRequest { Body = new ChemicalCollectionByNameRequest() });
    // TODO: Handle 'response' of type ChemicalCollectionFullResponse
}
catch (ApiException<ChemicalBatchSearchCollectionByNameError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalCollections.ChemicalBatchSearchCollectionByNameAsResult(
    new ChemicalBatchSearchCollectionByNameRequest { Body = new ChemicalCollectionByNameRequest() });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ChemicalCollectionFullResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalBatchSearchCollectionByNameRequest](src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalBatchSearchCollectionByNameRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ChemicalCollectionFullResponse](src/ChemicalInsightsApi/Models/ChemicalCollectionFullResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalBatchSearchCollectionByNameError](src/ChemicalInsightsApi/Errors/ChemicalBatchSearchCollectionByNameError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByNameError&gt;&gt; ChemicalBatchSearchCollectionByNameAsResult(ChemicalBatchSearchCollectionByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;CollectionChemicalIntegrateResponse&gt;&gt; ChemicalBatchSearchCollectionChemicalByCollectionGroups(ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroups(
        new ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest
        {
            Body = new CollectionChemicalIntegrateRequest
            {
                Collections = [[1L, 2L, 5L], [6L, 7L, 2L], [1L, 5L, 9L, 10L]],
            },
        });
    // TODO: Handle 'response' of type IReadOnlyList<CollectionChemicalIntegrateResponse>
}
catch (ApiException<ChemicalBatchSearchCollectionChemicalByCollectionGroupsError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsAsResult(
    new ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest
    {
        Body = new CollectionChemicalIntegrateRequest { Collections = [[1L, 2L, 5L], [6L, 7L, 2L], [1L, 5L, 9L, 10L]] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<CollectionChemicalIntegrateResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest](src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[CollectionChemicalIntegrateResponse](src/ChemicalInsightsApi/Models/CollectionChemicalIntegrateResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalBatchSearchCollectionChemicalByCollectionGroupsError](src/ChemicalInsightsApi/Errors/ChemicalBatchSearchCollectionChemicalByCollectionGroupsError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;CollectionChemicalIntegrateResponse&gt;, ChemicalBatchSearchCollectionChemicalByCollectionGroupsError&gt;&gt; ChemicalBatchSearchCollectionChemicalByCollectionGroupsAsResult(ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ChemicalCollectionFullResponse&gt; ChemicalGetCollectionById(ChemicalGetCollectionByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalCollections.ChemicalGetCollectionById(new ChemicalGetCollectionByIdRequest
    {
        Id = 101L,
    });
    // TODO: Handle 'response' of type ChemicalCollectionFullResponse
}
catch (ApiException<ChemicalGetCollectionByIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalCollections.ChemicalGetCollectionByIdAsResult(new ChemicalGetCollectionByIdRequest
{
    Id = 101L,
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ChemicalCollectionFullResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalGetCollectionByIdRequest](src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalGetCollectionByIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ChemicalCollectionFullResponse](src/ChemicalInsightsApi/Models/ChemicalCollectionFullResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalGetCollectionByIdError](src/ChemicalInsightsApi/Errors/ChemicalGetCollectionByIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ChemicalCollectionFullResponse, ChemicalGetCollectionByIdError&gt;&gt; ChemicalGetCollectionByIdAsResult(ChemicalGetCollectionByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ChemicalCollectionsResponse&gt; ChemicalListCollection(ChemicalListCollectionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalCollections.ChemicalListCollection(new ChemicalListCollectionRequest
    {
        Projection = CollectionCatalogProjection.Full,
    });
    // TODO: Handle 'response' of type ChemicalCollectionsResponse
}
catch (ApiException<ChemicalListCollectionError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalCollections.ChemicalListCollectionAsResult(new ChemicalListCollectionRequest
{
    Projection = CollectionCatalogProjection.Full,
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ChemicalCollectionsResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalListCollectionRequest](src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalListCollectionRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ChemicalCollectionsResponse](src/ChemicalInsightsApi/Models/AnyOf/ChemicalCollectionsResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalListCollectionError](src/ChemicalInsightsApi/Errors/ChemicalListCollectionError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ChemicalCollectionsResponse, ChemicalListCollectionError&gt;&gt; ChemicalListCollectionAsResult(ChemicalListCollectionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CollectionChemicalListResponse&gt; ChemicalListCollectionChemical(ChemicalListCollectionChemicalRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalCollections.ChemicalListCollectionChemical(
        new ChemicalListCollectionChemicalRequest());
    // TODO: Handle 'response' of type CollectionChemicalListResponse
}
catch (ApiException<ChemicalListCollectionChemicalError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalCollections.ChemicalListCollectionChemicalAsResult(
    new ChemicalListCollectionChemicalRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CollectionChemicalListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalListCollectionChemicalRequest](src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalListCollectionChemicalRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CollectionChemicalListResponse](src/ChemicalInsightsApi/Models/CollectionChemicalListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalListCollectionChemicalError](src/ChemicalInsightsApi/Errors/ChemicalListCollectionChemicalError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CollectionChemicalListResponse, ChemicalListCollectionChemicalError&gt;&gt; ChemicalListCollectionChemicalAsResult(ChemicalListCollectionChemicalRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ChemicalCollectionFullResponse&gt; ChemicalSearchCollectionByName(ChemicalSearchCollectionByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalCollections.ChemicalSearchCollectionByName(
        new ChemicalSearchCollectionByNameRequest { Name = "Priority Pollutants" });
    // TODO: Handle 'response' of type ChemicalCollectionFullResponse
}
catch (ApiException<ChemicalSearchCollectionByNameError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalCollections.ChemicalSearchCollectionByNameAsResult(
    new ChemicalSearchCollectionByNameRequest { Name = "Priority Pollutants" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ChemicalCollectionFullResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalSearchCollectionByNameRequest](src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalSearchCollectionByNameRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ChemicalCollectionFullResponse](src/ChemicalInsightsApi/Models/ChemicalCollectionFullResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalSearchCollectionByNameError](src/ChemicalInsightsApi/Errors/ChemicalSearchCollectionByNameError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ChemicalCollectionFullResponse, ChemicalSearchCollectionByNameError&gt;&gt; ChemicalSearchCollectionByNameAsResult(ChemicalSearchCollectionByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;CollectionChemicalByCichemResponse&gt;&gt; ChemicalSearchCollectionChemicalByCichemId(ChemicalSearchCollectionChemicalByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalCollections.ChemicalSearchCollectionChemicalByCichemId(
        new ChemicalSearchCollectionChemicalByCichemIdRequest
        {
            CichemId = "DTXCID7021",
            Projection = CollectionChemicalByCichemProjection.Chemicaldetails,
        });
    // TODO: Handle 'response' of type IReadOnlyList<CollectionChemicalByCichemResponse>
}
catch (ApiException<ChemicalSearchCollectionChemicalByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdAsResult(
    new ChemicalSearchCollectionChemicalByCichemIdRequest
    {
        CichemId = "DTXCID7021",
        Projection = CollectionChemicalByCichemProjection.Chemicaldetails,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<CollectionChemicalByCichemResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalSearchCollectionChemicalByCichemIdRequest](src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalSearchCollectionChemicalByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[CollectionChemicalByCichemResponse](src/ChemicalInsightsApi/Models/OneOf/CollectionChemicalByCichemResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalSearchCollectionChemicalByCichemIdError](src/ChemicalInsightsApi/Errors/ChemicalSearchCollectionChemicalByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;CollectionChemicalByCichemResponse&gt;, ChemicalSearchCollectionChemicalByCichemIdError&gt;&gt; ChemicalSearchCollectionChemicalByCichemIdAsResult(ChemicalSearchCollectionChemicalByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;CollectionChemicalByCollectionResponse&gt;&gt; ChemicalSearchCollectionChemicalByCollectionId(ChemicalSearchCollectionChemicalByCollectionIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionId(
        new ChemicalSearchCollectionChemicalByCollectionIdRequest
        {
            CollectionId = 1L,
            Projection = CollectionChemicalByCollectionProjection.Full,
        });
    // TODO: Handle 'response' of type IReadOnlyList<CollectionChemicalByCollectionResponse>
}
catch (ApiException<ChemicalSearchCollectionChemicalByCollectionIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdAsResult(
    new ChemicalSearchCollectionChemicalByCollectionIdRequest
    {
        CollectionId = 1L,
        Projection = CollectionChemicalByCollectionProjection.Full,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<CollectionChemicalByCollectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalSearchCollectionChemicalByCollectionIdRequest](src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalSearchCollectionChemicalByCollectionIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[CollectionChemicalByCollectionResponse](src/ChemicalInsightsApi/Models/OneOf/CollectionChemicalByCollectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalSearchCollectionChemicalByCollectionIdError](src/ChemicalInsightsApi/Errors/ChemicalSearchCollectionChemicalByCollectionIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;CollectionChemicalByCollectionResponse&gt;, ChemicalSearchCollectionChemicalByCollectionIdError&gt;&gt; ChemicalSearchCollectionChemicalByCollectionIdAsResult(ChemicalSearchCollectionChemicalByCollectionIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalDetails

> Source: [ChemicalDetails](src/ChemicalInsightsApi/Api/ChemicalDetails.cs)

<details>
<summary><code>Task&lt;ChemicalDetailLookupResponse&gt; ChemicalBatchSearchDetailByCichemId(ChemicalBatchSearchDetailByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

<dl>
<dd>

### Usage

<dl>
<dd>

```csharp
try
{
    var response = await client.ChemicalDetails.ChemicalBatchSearchDetailByCichemId(
        new ChemicalBatchSearchDetailByCichemIdRequest
        {
            Body = new ChemicalDetailByCichemIdBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type ChemicalDetailLookupResponse
}
catch (ApiException<ChemicalBatchSearchDetailByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalDetails.ChemicalBatchSearchDetailByCichemIdAsResult(
    new ChemicalBatchSearchDetailByCichemIdRequest
    {
        Body = new ChemicalDetailByCichemIdBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ChemicalDetailLookupResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalBatchSearchDetailByCichemIdRequest](src/ChemicalInsightsApi/Requests/ChemicalDetails/ChemicalBatchSearchDetailByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ChemicalDetailLookupResponse](src/ChemicalInsightsApi/Models/ChemicalDetailLookupResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalBatchSearchDetailByCichemIdError](src/ChemicalInsightsApi/Errors/ChemicalBatchSearchDetailByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ChemicalDetailLookupResponse, ChemicalBatchSearchDetailByCichemIdError&gt;&gt; ChemicalBatchSearchDetailByCichemIdAsResult(ChemicalBatchSearchDetailByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ChemicalDetailListResponse&gt; ChemicalListDetail(ChemicalListDetailRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalDetails.ChemicalListDetail(new ChemicalListDetailRequest());
    // TODO: Handle 'response' of type ChemicalDetailListResponse
}
catch (ApiException<ChemicalListDetailError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalDetails.ChemicalListDetailAsResult(new ChemicalListDetailRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ChemicalDetailListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalListDetailRequest](src/ChemicalInsightsApi/Requests/ChemicalDetails/ChemicalListDetailRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ChemicalDetailListResponse](src/ChemicalInsightsApi/Models/ChemicalDetailListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalListDetailError](src/ChemicalInsightsApi/Errors/ChemicalListDetailError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ChemicalDetailListResponse, ChemicalListDetailError&gt;&gt; ChemicalListDetailAsResult(ChemicalListDetailRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ChemicalDetailLookupResponse&gt; ChemicalSearchDetailByCichemId(ChemicalSearchDetailByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

<dl>
<dd>

### Usage

<dl>
<dd>

```csharp
try
{
    var response = await client.ChemicalDetails.ChemicalSearchDetailByCichemId(new ChemicalSearchDetailByCichemIdRequest
    {
        CichemId = "CICHEM000201822",
    });
    // TODO: Handle 'response' of type ChemicalDetailLookupResponse
}
catch (ApiException<ChemicalSearchDetailByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalDetails.ChemicalSearchDetailByCichemIdAsResult(
    new ChemicalSearchDetailByCichemIdRequest { CichemId = "CICHEM000201822" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ChemicalDetailLookupResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalSearchDetailByCichemIdRequest](src/ChemicalInsightsApi/Requests/ChemicalDetails/ChemicalSearchDetailByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ChemicalDetailLookupResponse](src/ChemicalInsightsApi/Models/ChemicalDetailLookupResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalSearchDetailByCichemIdError](src/ChemicalInsightsApi/Errors/ChemicalSearchDetailByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ChemicalDetailLookupResponse, ChemicalSearchDetailByCichemIdError&gt;&gt; ChemicalSearchDetailByCichemIdAsResult(ChemicalSearchDetailByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalIdentifiers

> Source: [ChemicalIdentifiers](src/ChemicalInsightsApi/Api/ChemicalIdentifiers.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;ChemicalIdentifierResponse&gt;&gt; ChemicalSearchIdentifierByCichemId(ChemicalSearchIdentifierByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalIdentifiers.ChemicalSearchIdentifierByCichemId(
        new ChemicalSearchIdentifierByCichemIdRequest
        {
            CichemId = "CICHEM-001",
            Projection = ChemicalIdentifierProjection.Full,
        });
    // TODO: Handle 'response' of type IReadOnlyList<ChemicalIdentifierResponse>
}
catch (ApiException<ChemicalSearchIdentifierByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdAsResult(
    new ChemicalSearchIdentifierByCichemIdRequest
    {
        CichemId = "CICHEM-001",
        Projection = ChemicalIdentifierProjection.Full,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<ChemicalIdentifierResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalSearchIdentifierByCichemIdRequest](src/ChemicalInsightsApi/Requests/ChemicalIdentifiers/ChemicalSearchIdentifierByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[ChemicalIdentifierResponse](src/ChemicalInsightsApi/Models/OneOf/ChemicalIdentifierResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalSearchIdentifierByCichemIdError](src/ChemicalInsightsApi/Errors/ChemicalSearchIdentifierByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;ChemicalIdentifierResponse&gt;, ChemicalSearchIdentifierByCichemIdError&gt;&gt; ChemicalSearchIdentifierByCichemIdAsResult(ChemicalSearchIdentifierByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalImage

> Source: [ChemicalImage](src/ChemicalInsightsApi/Api/ChemicalImage.cs)

<details>
<summary><code>Task&lt;BinaryContent&gt; ChemicalGetImageByCichemId(ChemicalGetImageByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalImage.ChemicalGetImageByCichemId(new ChemicalGetImageByCichemIdRequest
    {
        CichemId = "CICHEM000201822",
        Type = ImageType.Png,
    });
    // TODO: Handle 'response' of type BinaryContent
}
catch (ApiException<ChemicalGetImageByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalImage.ChemicalGetImageByCichemIdAsResult(new ChemicalGetImageByCichemIdRequest
{
    CichemId = "CICHEM000201822",
    Type = ImageType.Png,
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type BinaryContent
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalGetImageByCichemIdRequest](src/ChemicalInsightsApi/Requests/ChemicalImage/ChemicalGetImageByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>BinaryContent</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalGetImageByCichemIdError](src/ChemicalInsightsApi/Errors/ChemicalGetImageByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;BinaryContent, ChemicalGetImageByCichemIdError&gt;&gt; ChemicalGetImageByCichemIdAsResult(ChemicalGetImageByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalProperties

> Source: [ChemicalProperties](src/ChemicalInsightsApi/Api/ChemicalProperties.cs)

<details>
<summary><code>Task&lt;ChemicalPropertyListResponse&gt; ChemicalListProperty(ChemicalListPropertyRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalProperties.ChemicalListProperty(new ChemicalListPropertyRequest());
    // TODO: Handle 'response' of type ChemicalPropertyListResponse
}
catch (ApiException<ChemicalListPropertyError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalProperties.ChemicalListPropertyAsResult(new ChemicalListPropertyRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ChemicalPropertyListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalListPropertyRequest](src/ChemicalInsightsApi/Requests/ChemicalProperties/ChemicalListPropertyRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ChemicalPropertyListResponse](src/ChemicalInsightsApi/Models/ChemicalPropertyListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalListPropertyError](src/ChemicalInsightsApi/Errors/ChemicalListPropertyError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ChemicalPropertyListResponse, ChemicalListPropertyError&gt;&gt; ChemicalListPropertyAsResult(ChemicalListPropertyRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;ChemicalPropertyProjectionResponse&gt;&gt; ChemicalSearchPropertyByCichemId(ChemicalSearchPropertyByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalProperties.ChemicalSearchPropertyByCichemId(
        new ChemicalSearchPropertyByCichemIdRequest
        {
            CichemId = "CICHEM000201822",
            Projection = ChemicalPropertiesProjection.CipherChemProps,
        });
    // TODO: Handle 'response' of type IReadOnlyList<ChemicalPropertyProjectionResponse>
}
catch (ApiException<ChemicalSearchPropertyByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalProperties.ChemicalSearchPropertyByCichemIdAsResult(
    new ChemicalSearchPropertyByCichemIdRequest
    {
        CichemId = "CICHEM000201822",
        Projection = ChemicalPropertiesProjection.CipherChemProps,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<ChemicalPropertyProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalSearchPropertyByCichemIdRequest](src/ChemicalInsightsApi/Requests/ChemicalProperties/ChemicalSearchPropertyByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[ChemicalPropertyProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/ChemicalPropertyProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalSearchPropertyByCichemIdError](src/ChemicalInsightsApi/Errors/ChemicalSearchPropertyByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;ChemicalPropertyProjectionResponse&gt;, ChemicalSearchPropertyByCichemIdError&gt;&gt; ChemicalSearchPropertyByCichemIdAsResult(ChemicalSearchPropertyByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalReferenceData

> Source: [ChemicalReferenceData](src/ChemicalInsightsApi/Api/ChemicalReferenceData.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;IdentifierTypeResponse&gt;&gt; ChemicalListIdentifierType(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalReferenceData.ChemicalListIdentifierType();
    // TODO: Handle 'response' of type IReadOnlyList<IdentifierTypeResponse>
}
catch (ApiException<ChemicalListIdentifierTypeError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalReferenceData.ChemicalListIdentifierTypeAsResult();
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<IdentifierTypeResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[IdentifierTypeResponse](src/ChemicalInsightsApi/Models/IdentifierTypeResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalListIdentifierTypeError](src/ChemicalInsightsApi/Errors/ChemicalListIdentifierTypeError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;IdentifierTypeResponse&gt;, ChemicalListIdentifierTypeError&gt;&gt; ChemicalListIdentifierTypeAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;QcLevelResponse&gt;&gt; ChemicalListQcLevel(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalReferenceData.ChemicalListQcLevel();
    // TODO: Handle 'response' of type IReadOnlyList<QcLevelResponse>
}
catch (ApiException<ChemicalListQcLevelError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalReferenceData.ChemicalListQcLevelAsResult();
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<QcLevelResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[QcLevelResponse](src/ChemicalInsightsApi/Models/QcLevelResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalListQcLevelError](src/ChemicalInsightsApi/Errors/ChemicalListQcLevelError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;QcLevelResponse&gt;, ChemicalListQcLevelError&gt;&gt; ChemicalListQcLevelAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ChemicalSearch

> Source: [ChemicalSearch](src/ChemicalInsightsApi/Api/ChemicalSearch.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;ChemicalBatchSearchResponse&gt;&gt; ChemicalBatchSearchChemicalByEqual(ChemicalBatchSearchChemicalByEqualRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalSearch.ChemicalBatchSearchChemicalByEqual(
        new ChemicalBatchSearchChemicalByEqualRequest { Body = "water\noxidane\n50000\nno-such-chemical" });
    // TODO: Handle 'response' of type IReadOnlyList<ChemicalBatchSearchResponse>
}
catch (ApiException<ChemicalBatchSearchChemicalByEqualError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalSearch.ChemicalBatchSearchChemicalByEqualAsResult(
    new ChemicalBatchSearchChemicalByEqualRequest { Body = "water\noxidane\n50000\nno-such-chemical" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<ChemicalBatchSearchResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalBatchSearchChemicalByEqualRequest](src/ChemicalInsightsApi/Requests/ChemicalSearch/ChemicalBatchSearchChemicalByEqualRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[ChemicalBatchSearchResponse](src/ChemicalInsightsApi/Models/ChemicalBatchSearchResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalBatchSearchChemicalByEqualError](src/ChemicalInsightsApi/Errors/ChemicalBatchSearchChemicalByEqualError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;ChemicalBatchSearchResponse&gt;, ChemicalBatchSearchChemicalByEqualError&gt;&gt; ChemicalBatchSearchChemicalByEqualAsResult(ChemicalBatchSearchChemicalByEqualRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ChemicalSearchStandardSearchResponse&gt; ChemicalSearchChemicalByContain(ChemicalSearchChemicalByContainRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalSearch.ChemicalSearchChemicalByContain(
        new ChemicalSearchChemicalByContainRequest { Word = "chloride" });
    // TODO: Handle 'response' of type ChemicalSearchStandardSearchResponse
}
catch (ApiException<ChemicalSearchChemicalByContainError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalSearch.ChemicalSearchChemicalByContainAsResult(
    new ChemicalSearchChemicalByContainRequest { Word = "chloride" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ChemicalSearchStandardSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalSearchChemicalByContainRequest](src/ChemicalInsightsApi/Requests/ChemicalSearch/ChemicalSearchChemicalByContainRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ChemicalSearchStandardSearchResponse](src/ChemicalInsightsApi/Models/ChemicalSearchStandardSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalSearchChemicalByContainError](src/ChemicalInsightsApi/Errors/ChemicalSearchChemicalByContainError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByContainError&gt;&gt; ChemicalSearchChemicalByContainAsResult(ChemicalSearchChemicalByContainRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ChemicalSearchStandardSearchResponse&gt; ChemicalSearchChemicalByEqual(ChemicalSearchChemicalByEqualRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalSearch.ChemicalSearchChemicalByEqual(new ChemicalSearchChemicalByEqualRequest
    {
        Word = "50-00-0",
    });
    // TODO: Handle 'response' of type ChemicalSearchStandardSearchResponse
}
catch (ApiException<ChemicalSearchChemicalByEqualError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalSearch.ChemicalSearchChemicalByEqualAsResult(new ChemicalSearchChemicalByEqualRequest
{
    Word = "50-00-0",
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ChemicalSearchStandardSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalSearchChemicalByEqualRequest](src/ChemicalInsightsApi/Requests/ChemicalSearch/ChemicalSearchChemicalByEqualRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ChemicalSearchStandardSearchResponse](src/ChemicalInsightsApi/Models/ChemicalSearchStandardSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalSearchChemicalByEqualError](src/ChemicalInsightsApi/Errors/ChemicalSearchChemicalByEqualError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByEqualError&gt;&gt; ChemicalSearchChemicalByEqualAsResult(ChemicalSearchChemicalByEqualRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ChemicalSearchStandardSearchResponse&gt; ChemicalSearchChemicalByStartWith(ChemicalSearchChemicalByStartWithRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ChemicalSearch.ChemicalSearchChemicalByStartWith(
        new ChemicalSearchChemicalByStartWithRequest { Word = "water", Top = 100 });
    // TODO: Handle 'response' of type ChemicalSearchStandardSearchResponse
}
catch (ApiException<ChemicalSearchChemicalByStartWithError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ChemicalSearch.ChemicalSearchChemicalByStartWithAsResult(
    new ChemicalSearchChemicalByStartWithRequest { Word = "water", Top = 100 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ChemicalSearchStandardSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ChemicalSearchChemicalByStartWithRequest](src/ChemicalInsightsApi/Requests/ChemicalSearch/ChemicalSearchChemicalByStartWithRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ChemicalSearchStandardSearchResponse](src/ChemicalInsightsApi/Models/ChemicalSearchStandardSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ChemicalSearchChemicalByStartWithError](src/ChemicalInsightsApi/Errors/ChemicalSearchChemicalByStartWithError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByStartWithError&gt;&gt; ChemicalSearchChemicalByStartWithAsResult(ChemicalSearchChemicalByStartWithRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureCdrConsumer

> Source: [ExposureCdrConsumer](src/ChemicalInsightsApi/Api/ExposureCdrConsumer.cs)

<details>
<summary><code>Task&lt;CdrConsumerDataFullSearchResponse&gt; ExposureBatchSearchCdrConsumerDataByCichemId(ExposureBatchSearchCdrConsumerDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemId(
        new ExposureBatchSearchCdrConsumerDataByCichemIdRequest
        {
            Body = new CdrConsumerDataBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type CdrConsumerDataFullSearchResponse
}
catch (ApiException<ExposureBatchSearchCdrConsumerDataByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdAsResult(
    new ExposureBatchSearchCdrConsumerDataByCichemIdRequest
    {
        Body = new CdrConsumerDataBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CdrConsumerDataFullSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchCdrConsumerDataByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureCdrConsumer/ExposureBatchSearchCdrConsumerDataByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CdrConsumerDataFullSearchResponse](src/ChemicalInsightsApi/Models/CdrConsumerDataFullSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchCdrConsumerDataByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchCdrConsumerDataByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CdrConsumerDataFullSearchResponse, ExposureBatchSearchCdrConsumerDataByCichemIdError&gt;&gt; ExposureBatchSearchCdrConsumerDataByCichemIdAsResult(ExposureBatchSearchCdrConsumerDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CdrConsumerSummaryFullSearchResponse&gt; ExposureBatchSearchCdrConsumerSummaryByCichemId(ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemId(
        new ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest
        {
            Body = new CdrConsumerSummaryBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type CdrConsumerSummaryFullSearchResponse
}
catch (ApiException<ExposureBatchSearchCdrConsumerSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdAsResult(
    new ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest
    {
        Body = new CdrConsumerSummaryBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CdrConsumerSummaryFullSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureCdrConsumer/ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CdrConsumerSummaryFullSearchResponse](src/ChemicalInsightsApi/Models/CdrConsumerSummaryFullSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchCdrConsumerSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchCdrConsumerSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CdrConsumerSummaryFullSearchResponse, ExposureBatchSearchCdrConsumerSummaryByCichemIdError&gt;&gt; ExposureBatchSearchCdrConsumerSummaryByCichemIdAsResult(ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CdrConsumerDataListResponse&gt; ExposureListCdrConsumerData(ExposureListCdrConsumerDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCdrConsumer.ExposureListCdrConsumerData(
        new ExposureListCdrConsumerDataRequest());
    // TODO: Handle 'response' of type CdrConsumerDataListResponse
}
catch (ApiException<ExposureListCdrConsumerDataError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCdrConsumer.ExposureListCdrConsumerDataAsResult(
    new ExposureListCdrConsumerDataRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CdrConsumerDataListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListCdrConsumerDataRequest](src/ChemicalInsightsApi/Requests/ExposureCdrConsumer/ExposureListCdrConsumerDataRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CdrConsumerDataListResponse](src/ChemicalInsightsApi/Models/CdrConsumerDataListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListCdrConsumerDataError](src/ChemicalInsightsApi/Errors/ExposureListCdrConsumerDataError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CdrConsumerDataListResponse, ExposureListCdrConsumerDataError&gt;&gt; ExposureListCdrConsumerDataAsResult(ExposureListCdrConsumerDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CdrConsumerSummaryListResponse&gt; ExposureListCdrConsumerSummary(ExposureListCdrConsumerSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCdrConsumer.ExposureListCdrConsumerSummary(
        new ExposureListCdrConsumerSummaryRequest());
    // TODO: Handle 'response' of type CdrConsumerSummaryListResponse
}
catch (ApiException<ExposureListCdrConsumerSummaryError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCdrConsumer.ExposureListCdrConsumerSummaryAsResult(
    new ExposureListCdrConsumerSummaryRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CdrConsumerSummaryListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListCdrConsumerSummaryRequest](src/ChemicalInsightsApi/Requests/ExposureCdrConsumer/ExposureListCdrConsumerSummaryRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CdrConsumerSummaryListResponse](src/ChemicalInsightsApi/Models/CdrConsumerSummaryListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListCdrConsumerSummaryError](src/ChemicalInsightsApi/Errors/ExposureListCdrConsumerSummaryError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CdrConsumerSummaryListResponse, ExposureListCdrConsumerSummaryError&gt;&gt; ExposureListCdrConsumerSummaryAsResult(ExposureListCdrConsumerSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CdrConsumerDataResponse&gt; ExposureSearchCdrConsumerDataByCichemId(ExposureSearchCdrConsumerDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemId(
        new ExposureSearchCdrConsumerDataByCichemIdRequest { CichemId = "CICHEM-12345" });
    // TODO: Handle 'response' of type CdrConsumerDataResponse
}
catch (ApiException<ExposureSearchCdrConsumerDataByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdAsResult(
    new ExposureSearchCdrConsumerDataByCichemIdRequest { CichemId = "CICHEM-12345" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CdrConsumerDataResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchCdrConsumerDataByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureCdrConsumer/ExposureSearchCdrConsumerDataByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CdrConsumerDataResponse](src/ChemicalInsightsApi/Models/CdrConsumerDataResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchCdrConsumerDataByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchCdrConsumerDataByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CdrConsumerDataResponse, ExposureSearchCdrConsumerDataByCichemIdError&gt;&gt; ExposureSearchCdrConsumerDataByCichemIdAsResult(ExposureSearchCdrConsumerDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CdrConsumerSummaryResponse&gt; ExposureSearchCdrConsumerSummaryByCichemId(ExposureSearchCdrConsumerSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemId(
        new ExposureSearchCdrConsumerSummaryByCichemIdRequest { CichemId = "CICHEM-12345" });
    // TODO: Handle 'response' of type CdrConsumerSummaryResponse
}
catch (ApiException<ExposureSearchCdrConsumerSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdAsResult(
    new ExposureSearchCdrConsumerSummaryByCichemIdRequest { CichemId = "CICHEM-12345" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CdrConsumerSummaryResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchCdrConsumerSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureCdrConsumer/ExposureSearchCdrConsumerSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CdrConsumerSummaryResponse](src/ChemicalInsightsApi/Models/CdrConsumerSummaryResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchCdrConsumerSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchCdrConsumerSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CdrConsumerSummaryResponse, ExposureSearchCdrConsumerSummaryByCichemIdError&gt;&gt; ExposureSearchCdrConsumerSummaryByCichemIdAsResult(ExposureSearchCdrConsumerSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureCdrIndustrial

> Source: [ExposureCdrIndustrial](src/ChemicalInsightsApi/Api/ExposureCdrIndustrial.cs)

<details>
<summary><code>Task&lt;CdrIndustrialDataFullSearchResponse&gt; ExposureBatchSearchCdrIndustrialDataByCichemId(ExposureBatchSearchCdrIndustrialDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemId(
        new ExposureBatchSearchCdrIndustrialDataByCichemIdRequest
        {
            Body = new CdrIndustrialDataBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type CdrIndustrialDataFullSearchResponse
}
catch (ApiException<ExposureBatchSearchCdrIndustrialDataByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdAsResult(
    new ExposureBatchSearchCdrIndustrialDataByCichemIdRequest
    {
        Body = new CdrIndustrialDataBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CdrIndustrialDataFullSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchCdrIndustrialDataByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureCdrIndustrial/ExposureBatchSearchCdrIndustrialDataByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CdrIndustrialDataFullSearchResponse](src/ChemicalInsightsApi/Models/CdrIndustrialDataFullSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchCdrIndustrialDataByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchCdrIndustrialDataByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CdrIndustrialDataFullSearchResponse, ExposureBatchSearchCdrIndustrialDataByCichemIdError&gt;&gt; ExposureBatchSearchCdrIndustrialDataByCichemIdAsResult(ExposureBatchSearchCdrIndustrialDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CdrIndustrialSummaryFullSearchResponse&gt; ExposureBatchSearchCdrIndustrialSummaryByCichemId(ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemId(
        new ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest
        {
            Body = new CdrIndustrialSummaryBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type CdrIndustrialSummaryFullSearchResponse
}
catch (ApiException<ExposureBatchSearchCdrIndustrialSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdAsResult(
    new ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest
    {
        Body = new CdrIndustrialSummaryBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CdrIndustrialSummaryFullSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureCdrIndustrial/ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CdrIndustrialSummaryFullSearchResponse](src/ChemicalInsightsApi/Models/CdrIndustrialSummaryFullSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchCdrIndustrialSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchCdrIndustrialSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CdrIndustrialSummaryFullSearchResponse, ExposureBatchSearchCdrIndustrialSummaryByCichemIdError&gt;&gt; ExposureBatchSearchCdrIndustrialSummaryByCichemIdAsResult(ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CdrIndustrialDataListResponse&gt; ExposureListCdrIndustrialData(ExposureListCdrIndustrialDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCdrIndustrial.ExposureListCdrIndustrialData(
        new ExposureListCdrIndustrialDataRequest());
    // TODO: Handle 'response' of type CdrIndustrialDataListResponse
}
catch (ApiException<ExposureListCdrIndustrialDataError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCdrIndustrial.ExposureListCdrIndustrialDataAsResult(
    new ExposureListCdrIndustrialDataRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CdrIndustrialDataListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListCdrIndustrialDataRequest](src/ChemicalInsightsApi/Requests/ExposureCdrIndustrial/ExposureListCdrIndustrialDataRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CdrIndustrialDataListResponse](src/ChemicalInsightsApi/Models/CdrIndustrialDataListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListCdrIndustrialDataError](src/ChemicalInsightsApi/Errors/ExposureListCdrIndustrialDataError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CdrIndustrialDataListResponse, ExposureListCdrIndustrialDataError&gt;&gt; ExposureListCdrIndustrialDataAsResult(ExposureListCdrIndustrialDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CdrIndustrialSummaryListResponse&gt; ExposureListCdrIndustrialSummary(ExposureListCdrIndustrialSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCdrIndustrial.ExposureListCdrIndustrialSummary(
        new ExposureListCdrIndustrialSummaryRequest());
    // TODO: Handle 'response' of type CdrIndustrialSummaryListResponse
}
catch (ApiException<ExposureListCdrIndustrialSummaryError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryAsResult(
    new ExposureListCdrIndustrialSummaryRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CdrIndustrialSummaryListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListCdrIndustrialSummaryRequest](src/ChemicalInsightsApi/Requests/ExposureCdrIndustrial/ExposureListCdrIndustrialSummaryRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CdrIndustrialSummaryListResponse](src/ChemicalInsightsApi/Models/CdrIndustrialSummaryListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListCdrIndustrialSummaryError](src/ChemicalInsightsApi/Errors/ExposureListCdrIndustrialSummaryError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CdrIndustrialSummaryListResponse, ExposureListCdrIndustrialSummaryError&gt;&gt; ExposureListCdrIndustrialSummaryAsResult(ExposureListCdrIndustrialSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CdrIndustrialDataResponse&gt; ExposureSearchCdrIndustrialDataByCichemId(ExposureSearchCdrIndustrialDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemId(
        new ExposureSearchCdrIndustrialDataByCichemIdRequest { CichemId = "CICHEM-12345" });
    // TODO: Handle 'response' of type CdrIndustrialDataResponse
}
catch (ApiException<ExposureSearchCdrIndustrialDataByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdAsResult(
    new ExposureSearchCdrIndustrialDataByCichemIdRequest { CichemId = "CICHEM-12345" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CdrIndustrialDataResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchCdrIndustrialDataByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureCdrIndustrial/ExposureSearchCdrIndustrialDataByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CdrIndustrialDataResponse](src/ChemicalInsightsApi/Models/CdrIndustrialDataResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchCdrIndustrialDataByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchCdrIndustrialDataByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CdrIndustrialDataResponse, ExposureSearchCdrIndustrialDataByCichemIdError&gt;&gt; ExposureSearchCdrIndustrialDataByCichemIdAsResult(ExposureSearchCdrIndustrialDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CdrIndustrialSummaryResponse&gt; ExposureSearchCdrIndustrialSummaryByCichemId(ExposureSearchCdrIndustrialSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemId(
        new ExposureSearchCdrIndustrialSummaryByCichemIdRequest { CichemId = "CICHEM-12345" });
    // TODO: Handle 'response' of type CdrIndustrialSummaryResponse
}
catch (ApiException<ExposureSearchCdrIndustrialSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdAsResult(
    new ExposureSearchCdrIndustrialSummaryByCichemIdRequest { CichemId = "CICHEM-12345" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CdrIndustrialSummaryResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchCdrIndustrialSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureCdrIndustrial/ExposureSearchCdrIndustrialSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CdrIndustrialSummaryResponse](src/ChemicalInsightsApi/Models/CdrIndustrialSummaryResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchCdrIndustrialSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchCdrIndustrialSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CdrIndustrialSummaryResponse, ExposureSearchCdrIndustrialSummaryByCichemIdError&gt;&gt; ExposureSearchCdrIndustrialSummaryByCichemIdAsResult(ExposureSearchCdrIndustrialSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureCache

> Source: [ExposureCache](src/ChemicalInsightsApi/Api/ExposureCache.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;CacheStatusResponse&gt;&gt; GetExposureCacheStatuses(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCache.GetExposureCacheStatuses();
    // TODO: Handle 'response' of type IReadOnlyList<CacheStatusResponse>
}
catch (ApiException<GetExposureCacheStatusesError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCache.GetExposureCacheStatusesAsResult();
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<CacheStatusResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[CacheStatusResponse](src/ChemicalInsightsApi/Models/CacheStatusResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[GetExposureCacheStatusesError](src/ChemicalInsightsApi/Errors/GetExposureCacheStatusesError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;CacheStatusResponse&gt;, GetExposureCacheStatusesError&gt;&gt; GetExposureCacheStatusesAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;ExposureCardResponse&gt;&gt; GetExposureCardSnapshot(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureCache.GetExposureCardSnapshot();
    // TODO: Handle 'response' of type IReadOnlyList<ExposureCardResponse>
}
catch (ApiException<GetExposureCardSnapshotError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureCache.GetExposureCardSnapshotAsResult();
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<ExposureCardResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[ExposureCardResponse](src/ChemicalInsightsApi/Models/ExposureCardResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[GetExposureCardSnapshotError](src/ChemicalInsightsApi/Errors/GetExposureCardSnapshotError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;ExposureCardResponse&gt;, GetExposureCardSnapshotError&gt;&gt; GetExposureCardSnapshotAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureEmission

> Source: [ExposureEmission](src/ChemicalInsightsApi/Api/ExposureEmission.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;EmissionProjectionResponse&gt;&gt; ExposureBatchSearchEmissionByCichemId(ExposureBatchSearchEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureEmission.ExposureBatchSearchEmissionByCichemId(
        new ExposureBatchSearchEmissionByCichemIdRequest
        {
            Projection = EmissionProjection.Detail,
            Body = new EmissionCichemIdBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<EmissionProjectionResponse>
}
catch (ApiException<ExposureBatchSearchEmissionByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureEmission.ExposureBatchSearchEmissionByCichemIdAsResult(
    new ExposureBatchSearchEmissionByCichemIdRequest
    {
        Projection = EmissionProjection.Detail,
        Body = new EmissionCichemIdBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<EmissionProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchEmissionByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureBatchSearchEmissionByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[EmissionProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/EmissionProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchEmissionByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchEmissionByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;EmissionProjectionResponse&gt;, ExposureBatchSearchEmissionByCichemIdError&gt;&gt; ExposureBatchSearchEmissionByCichemIdAsResult(ExposureBatchSearchEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;PredictedEmissionProjectionResponse&gt;&gt; ExposureBatchSearchPredictedEmissionByCichemId(ExposureBatchSearchPredictedEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemId(
        new ExposureBatchSearchPredictedEmissionByCichemIdRequest
        {
            Projection = EmissionProjection.Detail,
            Body = new EmissionCichemIdBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<PredictedEmissionProjectionResponse>
}
catch (ApiException<ExposureBatchSearchPredictedEmissionByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdAsResult(
    new ExposureBatchSearchPredictedEmissionByCichemIdRequest
    {
        Projection = EmissionProjection.Detail,
        Body = new EmissionCichemIdBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<PredictedEmissionProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchPredictedEmissionByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureBatchSearchPredictedEmissionByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[PredictedEmissionProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/PredictedEmissionProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchPredictedEmissionByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchPredictedEmissionByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;PredictedEmissionProjectionResponse&gt;, ExposureBatchSearchPredictedEmissionByCichemIdError&gt;&gt; ExposureBatchSearchPredictedEmissionByCichemIdAsResult(ExposureBatchSearchPredictedEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;ProductionUseProjectionResponse&gt;&gt; ExposureBatchSearchProductionUseByCichemId(ExposureBatchSearchProductionUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureEmission.ExposureBatchSearchProductionUseByCichemId(
        new ExposureBatchSearchProductionUseByCichemIdRequest
        {
            Projection = ProductionUseProjection.Detail,
            Body = new EmissionCichemIdBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<ProductionUseProjectionResponse>
}
catch (ApiException<ExposureBatchSearchProductionUseByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureEmission.ExposureBatchSearchProductionUseByCichemIdAsResult(
    new ExposureBatchSearchProductionUseByCichemIdRequest
    {
        Projection = ProductionUseProjection.Detail,
        Body = new EmissionCichemIdBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<ProductionUseProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchProductionUseByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureBatchSearchProductionUseByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[ProductionUseProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/ProductionUseProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchProductionUseByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchProductionUseByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;ProductionUseProjectionResponse&gt;, ExposureBatchSearchProductionUseByCichemIdError&gt;&gt; ExposureBatchSearchProductionUseByCichemIdAsResult(ExposureBatchSearchProductionUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;EmissionListResponse&gt; ExposureListEmission(ExposureListEmissionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureEmission.ExposureListEmission(new ExposureListEmissionRequest());
    // TODO: Handle 'response' of type EmissionListResponse
}
catch (ApiException<ExposureListEmissionError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureEmission.ExposureListEmissionAsResult(new ExposureListEmissionRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type EmissionListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListEmissionRequest](src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureListEmissionRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[EmissionListResponse](src/ChemicalInsightsApi/Models/EmissionListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListEmissionError](src/ChemicalInsightsApi/Errors/ExposureListEmissionError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;EmissionListResponse, ExposureListEmissionError&gt;&gt; ExposureListEmissionAsResult(ExposureListEmissionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;PredictedEmissionListResponse&gt; ExposureListPredictedEmission(ExposureListPredictedEmissionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureEmission.ExposureListPredictedEmission(
        new ExposureListPredictedEmissionRequest());
    // TODO: Handle 'response' of type PredictedEmissionListResponse
}
catch (ApiException<ExposureListPredictedEmissionError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureEmission.ExposureListPredictedEmissionAsResult(
    new ExposureListPredictedEmissionRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type PredictedEmissionListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListPredictedEmissionRequest](src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureListPredictedEmissionRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[PredictedEmissionListResponse](src/ChemicalInsightsApi/Models/PredictedEmissionListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListPredictedEmissionError](src/ChemicalInsightsApi/Errors/ExposureListPredictedEmissionError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;PredictedEmissionListResponse, ExposureListPredictedEmissionError&gt;&gt; ExposureListPredictedEmissionAsResult(ExposureListPredictedEmissionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ProductionUseListResponse&gt; ExposureListProductionUse(ExposureListProductionUseRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureEmission.ExposureListProductionUse(new ExposureListProductionUseRequest());
    // TODO: Handle 'response' of type ProductionUseListResponse
}
catch (ApiException<ExposureListProductionUseError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureEmission.ExposureListProductionUseAsResult(new ExposureListProductionUseRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ProductionUseListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListProductionUseRequest](src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureListProductionUseRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ProductionUseListResponse](src/ChemicalInsightsApi/Models/ProductionUseListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListProductionUseError](src/ChemicalInsightsApi/Errors/ExposureListProductionUseError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ProductionUseListResponse, ExposureListProductionUseError&gt;&gt; ExposureListProductionUseAsResult(ExposureListProductionUseRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;EmissionProjectionResponse&gt;&gt; ExposureSearchEmissionByCichemId(ExposureSearchEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureEmission.ExposureSearchEmissionByCichemId(
        new ExposureSearchEmissionByCichemIdRequest { CichemId = "DTXCID...", Projection = EmissionProjection.Detail });
    // TODO: Handle 'response' of type IReadOnlyList<EmissionProjectionResponse>
}
catch (ApiException<ExposureSearchEmissionByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureEmission.ExposureSearchEmissionByCichemIdAsResult(
    new ExposureSearchEmissionByCichemIdRequest { CichemId = "DTXCID...", Projection = EmissionProjection.Detail });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<EmissionProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchEmissionByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureSearchEmissionByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[EmissionProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/EmissionProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchEmissionByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchEmissionByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;EmissionProjectionResponse&gt;, ExposureSearchEmissionByCichemIdError&gt;&gt; ExposureSearchEmissionByCichemIdAsResult(ExposureSearchEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;EmissionProjectionResponse&gt;&gt; ExposureSearchPredictedEmissionByCichemId(ExposureSearchPredictedEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureEmission.ExposureSearchPredictedEmissionByCichemId(
        new ExposureSearchPredictedEmissionByCichemIdRequest
        {
            CichemId = "DTXCID...",
            Projection = EmissionProjection.Detail,
        });
    // TODO: Handle 'response' of type IReadOnlyList<EmissionProjectionResponse>
}
catch (ApiException<ExposureSearchPredictedEmissionByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureEmission.ExposureSearchPredictedEmissionByCichemIdAsResult(
    new ExposureSearchPredictedEmissionByCichemIdRequest
    {
        CichemId = "DTXCID...",
        Projection = EmissionProjection.Detail,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<EmissionProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchPredictedEmissionByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureSearchPredictedEmissionByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[EmissionProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/EmissionProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchPredictedEmissionByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchPredictedEmissionByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;EmissionProjectionResponse&gt;, ExposureSearchPredictedEmissionByCichemIdError&gt;&gt; ExposureSearchPredictedEmissionByCichemIdAsResult(ExposureSearchPredictedEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;ProductionUseProjectionResponse&gt;&gt; ExposureSearchProductionUseByCichemId(ExposureSearchProductionUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureEmission.ExposureSearchProductionUseByCichemId(
        new ExposureSearchProductionUseByCichemIdRequest
        {
            CichemId = "DTXCID...",
            Projection = ProductionUseProjection.Detail,
        });
    // TODO: Handle 'response' of type IReadOnlyList<ProductionUseProjectionResponse>
}
catch (ApiException<ExposureSearchProductionUseByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureEmission.ExposureSearchProductionUseByCichemIdAsResult(
    new ExposureSearchProductionUseByCichemIdRequest
    {
        CichemId = "DTXCID...",
        Projection = ProductionUseProjection.Detail,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<ProductionUseProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchProductionUseByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureSearchProductionUseByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[ProductionUseProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/ProductionUseProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchProductionUseByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchProductionUseByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;ProductionUseProjectionResponse&gt;, ExposureSearchProductionUseByCichemIdError&gt;&gt; ExposureSearchProductionUseByCichemIdAsResult(ExposureSearchProductionUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureFunctionalUse

> Source: [ExposureFunctionalUse](src/ChemicalInsightsApi/Api/ExposureFunctionalUse.cs)

<details>
<summary><code>Task&lt;FunctionalUseFullSearchResponse&gt; ExposureBatchSearchCollectedFunctionalUseByCichemId(ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemId(
        new ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest
        {
            Body = new FunctionalUseBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type FunctionalUseFullSearchResponse
}
catch (ApiException<ExposureBatchSearchCollectedFunctionalUseByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdAsResult(
    new ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest
    {
        Body = new FunctionalUseBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type FunctionalUseFullSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureFunctionalUse/ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[FunctionalUseFullSearchResponse](src/ChemicalInsightsApi/Models/FunctionalUseFullSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchCollectedFunctionalUseByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchCollectedFunctionalUseByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;FunctionalUseFullSearchResponse, ExposureBatchSearchCollectedFunctionalUseByCichemIdError&gt;&gt; ExposureBatchSearchCollectedFunctionalUseByCichemIdAsResult(ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;PredictedFunctionalUseFullSearchResponse&gt; ExposureBatchSearchPredictedFunctionalUseByCichemId(ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemId(
        new ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest
        {
            Body = new PredictedFunctionalUseBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type PredictedFunctionalUseFullSearchResponse
}
catch (ApiException<ExposureBatchSearchPredictedFunctionalUseByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdAsResult(
    new ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest
    {
        Body = new PredictedFunctionalUseBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type PredictedFunctionalUseFullSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureFunctionalUse/ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[PredictedFunctionalUseFullSearchResponse](src/ChemicalInsightsApi/Models/PredictedFunctionalUseFullSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchPredictedFunctionalUseByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchPredictedFunctionalUseByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;PredictedFunctionalUseFullSearchResponse, ExposureBatchSearchPredictedFunctionalUseByCichemIdError&gt;&gt; ExposureBatchSearchPredictedFunctionalUseByCichemIdAsResult(ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;FunctionalUseListResponse&gt; ExposureListCollectedFunctionalUse(ExposureListCollectedFunctionalUseRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureFunctionalUse.ExposureListCollectedFunctionalUse(
        new ExposureListCollectedFunctionalUseRequest());
    // TODO: Handle 'response' of type FunctionalUseListResponse
}
catch (ApiException<ExposureListCollectedFunctionalUseError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureFunctionalUse.ExposureListCollectedFunctionalUseAsResult(
    new ExposureListCollectedFunctionalUseRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type FunctionalUseListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListCollectedFunctionalUseRequest](src/ChemicalInsightsApi/Requests/ExposureFunctionalUse/ExposureListCollectedFunctionalUseRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[FunctionalUseListResponse](src/ChemicalInsightsApi/Models/FunctionalUseListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListCollectedFunctionalUseError](src/ChemicalInsightsApi/Errors/ExposureListCollectedFunctionalUseError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;FunctionalUseListResponse, ExposureListCollectedFunctionalUseError&gt;&gt; ExposureListCollectedFunctionalUseAsResult(ExposureListCollectedFunctionalUseRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;PredictedFunctionalUseListResponse&gt; ExposureListPredictedFunctionalUse(ExposureListPredictedFunctionalUseRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureFunctionalUse.ExposureListPredictedFunctionalUse(
        new ExposureListPredictedFunctionalUseRequest());
    // TODO: Handle 'response' of type PredictedFunctionalUseListResponse
}
catch (ApiException<ExposureListPredictedFunctionalUseError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureFunctionalUse.ExposureListPredictedFunctionalUseAsResult(
    new ExposureListPredictedFunctionalUseRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type PredictedFunctionalUseListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListPredictedFunctionalUseRequest](src/ChemicalInsightsApi/Requests/ExposureFunctionalUse/ExposureListPredictedFunctionalUseRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[PredictedFunctionalUseListResponse](src/ChemicalInsightsApi/Models/PredictedFunctionalUseListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListPredictedFunctionalUseError](src/ChemicalInsightsApi/Errors/ExposureListPredictedFunctionalUseError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;PredictedFunctionalUseListResponse, ExposureListPredictedFunctionalUseError&gt;&gt; ExposureListPredictedFunctionalUseAsResult(ExposureListPredictedFunctionalUseRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;FunctionalUseResponse&gt; ExposureSearchCollectedFunctionalUseByCichemId(ExposureSearchCollectedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemId(
        new ExposureSearchCollectedFunctionalUseByCichemIdRequest { CichemId = "CICHEM-12345" });
    // TODO: Handle 'response' of type FunctionalUseResponse
}
catch (ApiException<ExposureSearchCollectedFunctionalUseByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdAsResult(
    new ExposureSearchCollectedFunctionalUseByCichemIdRequest { CichemId = "CICHEM-12345" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type FunctionalUseResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchCollectedFunctionalUseByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureFunctionalUse/ExposureSearchCollectedFunctionalUseByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[FunctionalUseResponse](src/ChemicalInsightsApi/Models/FunctionalUseResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchCollectedFunctionalUseByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchCollectedFunctionalUseByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;FunctionalUseResponse, ExposureSearchCollectedFunctionalUseByCichemIdError&gt;&gt; ExposureSearchCollectedFunctionalUseByCichemIdAsResult(ExposureSearchCollectedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;PredictedFunctionalUseResponse&gt; ExposureSearchPredictedFunctionalUseByCichemId(ExposureSearchPredictedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemId(
        new ExposureSearchPredictedFunctionalUseByCichemIdRequest { CichemId = "CICHEM-12345" });
    // TODO: Handle 'response' of type PredictedFunctionalUseResponse
}
catch (ApiException<ExposureSearchPredictedFunctionalUseByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdAsResult(
    new ExposureSearchPredictedFunctionalUseByCichemIdRequest { CichemId = "CICHEM-12345" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type PredictedFunctionalUseResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchPredictedFunctionalUseByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureFunctionalUse/ExposureSearchPredictedFunctionalUseByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[PredictedFunctionalUseResponse](src/ChemicalInsightsApi/Models/PredictedFunctionalUseResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchPredictedFunctionalUseByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchPredictedFunctionalUseByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;PredictedFunctionalUseResponse, ExposureSearchPredictedFunctionalUseByCichemIdError&gt;&gt; ExposureSearchPredictedFunctionalUseByCichemIdAsResult(ExposureSearchPredictedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureHttk

> Source: [ExposureHttk](src/ChemicalInsightsApi/Api/ExposureHttk.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HttkFullResponse&gt;&gt; ExposureBatchSearchHttkByCichemId(ExposureBatchSearchHttkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureHttk.ExposureBatchSearchHttkByCichemId(
        new ExposureBatchSearchHttkByCichemIdRequest
        {
            Body = new HttkBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<HttkFullResponse>
}
catch (ApiException<ExposureBatchSearchHttkByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureHttk.ExposureBatchSearchHttkByCichemIdAsResult(
    new ExposureBatchSearchHttkByCichemIdRequest
    {
        Body = new HttkBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HttkFullResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchHttkByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureHttk/ExposureBatchSearchHttkByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HttkFullResponse](src/ChemicalInsightsApi/Models/HttkFullResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchHttkByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchHttkByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HttkFullResponse&gt;, ExposureBatchSearchHttkByCichemIdError&gt;&gt; ExposureBatchSearchHttkByCichemIdAsResult(ExposureBatchSearchHttkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;HttkListResponse&gt; ExposureListHttk(ExposureListHttkRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureHttk.ExposureListHttk(new ExposureListHttkRequest());
    // TODO: Handle 'response' of type HttkListResponse
}
catch (ApiException<ExposureListHttkError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureHttk.ExposureListHttkAsResult(new ExposureListHttkRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type HttkListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListHttkRequest](src/ChemicalInsightsApi/Requests/ExposureHttk/ExposureListHttkRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[HttkListResponse](src/ChemicalInsightsApi/Models/HttkListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListHttkError](src/ChemicalInsightsApi/Errors/ExposureListHttkError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;HttkListResponse, ExposureListHttkError&gt;&gt; ExposureListHttkAsResult(ExposureListHttkRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HttkFullResponse&gt;&gt; ExposureSearchHttkByCichemId(ExposureSearchHttkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureHttk.ExposureSearchHttkByCichemId(new ExposureSearchHttkByCichemIdRequest
    {
        CichemId = "CICHEM000255695",
    });
    // TODO: Handle 'response' of type IReadOnlyList<HttkFullResponse>
}
catch (ApiException<ExposureSearchHttkByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureHttk.ExposureSearchHttkByCichemIdAsResult(new ExposureSearchHttkByCichemIdRequest
{
    CichemId = "CICHEM000255695",
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HttkFullResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchHttkByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureHttk/ExposureSearchHttkByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HttkFullResponse](src/ChemicalInsightsApi/Models/HttkFullResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchHttkByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchHttkByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HttkFullResponse&gt;, ExposureSearchHttkByCichemIdError&gt;&gt; ExposureSearchHttkByCichemIdAsResult(ExposureSearchHttkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureIvive

> Source: [ExposureIvive](src/ChemicalInsightsApi/Api/ExposureIvive.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;IviveFullResponse&gt;&gt; ExposureBatchSearchIviveByCichemId(ExposureBatchSearchIviveByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIvive.ExposureBatchSearchIviveByCichemId(
        new ExposureBatchSearchIviveByCichemIdRequest
        {
            Body = new IviveBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<IviveFullResponse>
}
catch (ApiException<ExposureBatchSearchIviveByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIvive.ExposureBatchSearchIviveByCichemIdAsResult(
    new ExposureBatchSearchIviveByCichemIdRequest
    {
        Body = new IviveBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<IviveFullResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchIviveByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureIvive/ExposureBatchSearchIviveByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[IviveFullResponse](src/ChemicalInsightsApi/Models/IviveFullResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchIviveByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchIviveByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;IviveFullResponse&gt;, ExposureBatchSearchIviveByCichemIdError&gt;&gt; ExposureBatchSearchIviveByCichemIdAsResult(ExposureBatchSearchIviveByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;IviveChemicalProjectionResponse&gt;&gt; ExposureBatchSearchIviveChemicalByCichemId(ExposureBatchSearchIviveChemicalByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIvive.ExposureBatchSearchIviveChemicalByCichemId(
        new ExposureBatchSearchIviveChemicalByCichemIdRequest
        {
            Projection = IviveChemicalProjection.Detail,
            Body = new IviveChemicalBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<IviveChemicalProjectionResponse>
}
catch (ApiException<ExposureBatchSearchIviveChemicalByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdAsResult(
    new ExposureBatchSearchIviveChemicalByCichemIdRequest
    {
        Projection = IviveChemicalProjection.Detail,
        Body = new IviveChemicalBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<IviveChemicalProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchIviveChemicalByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureIvive/ExposureBatchSearchIviveChemicalByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[IviveChemicalProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/IviveChemicalProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchIviveChemicalByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchIviveChemicalByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;IviveChemicalProjectionResponse&gt;, ExposureBatchSearchIviveChemicalByCichemIdError&gt;&gt; ExposureBatchSearchIviveChemicalByCichemIdAsResult(ExposureBatchSearchIviveChemicalByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IviveListResponse&gt; ExposureListIvive(ExposureListIviveRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIvive.ExposureListIvive(new ExposureListIviveRequest());
    // TODO: Handle 'response' of type IviveListResponse
}
catch (ApiException<ExposureListIviveError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIvive.ExposureListIviveAsResult(new ExposureListIviveRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IviveListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListIviveRequest](src/ChemicalInsightsApi/Requests/ExposureIvive/ExposureListIviveRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[IviveListResponse](src/ChemicalInsightsApi/Models/IviveListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListIviveError](src/ChemicalInsightsApi/Errors/ExposureListIviveError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IviveListResponse, ExposureListIviveError&gt;&gt; ExposureListIviveAsResult(ExposureListIviveRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IviveChemicalListResponse&gt; ExposureListIviveChemical(ExposureListIviveChemicalRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIvive.ExposureListIviveChemical(new ExposureListIviveChemicalRequest());
    // TODO: Handle 'response' of type IviveChemicalListResponse
}
catch (ApiException<ExposureListIviveChemicalError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIvive.ExposureListIviveChemicalAsResult(new ExposureListIviveChemicalRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IviveChemicalListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListIviveChemicalRequest](src/ChemicalInsightsApi/Requests/ExposureIvive/ExposureListIviveChemicalRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[IviveChemicalListResponse](src/ChemicalInsightsApi/Models/IviveChemicalListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListIviveChemicalError](src/ChemicalInsightsApi/Errors/ExposureListIviveChemicalError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IviveChemicalListResponse, ExposureListIviveChemicalError&gt;&gt; ExposureListIviveChemicalAsResult(ExposureListIviveChemicalRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;IviveFullResponse&gt;&gt; ExposureSearchIviveByCichemId(ExposureSearchIviveByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIvive.ExposureSearchIviveByCichemId(new ExposureSearchIviveByCichemIdRequest
    {
        CichemId = "CICHEM000255695",
    });
    // TODO: Handle 'response' of type IReadOnlyList<IviveFullResponse>
}
catch (ApiException<ExposureSearchIviveByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIvive.ExposureSearchIviveByCichemIdAsResult(new ExposureSearchIviveByCichemIdRequest
{
    CichemId = "CICHEM000255695",
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<IviveFullResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchIviveByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureIvive/ExposureSearchIviveByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[IviveFullResponse](src/ChemicalInsightsApi/Models/IviveFullResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchIviveByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchIviveByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;IviveFullResponse&gt;, ExposureSearchIviveByCichemIdError&gt;&gt; ExposureSearchIviveByCichemIdAsResult(ExposureSearchIviveByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;IviveChemicalProjectionResponse&gt;&gt; ExposureSearchIviveChemicalByCichemId(ExposureSearchIviveChemicalByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIvive.ExposureSearchIviveChemicalByCichemId(
        new ExposureSearchIviveChemicalByCichemIdRequest
        {
            CichemId = "CICHEM000255695",
            Projection = IviveChemicalProjection.Detail,
        });
    // TODO: Handle 'response' of type IReadOnlyList<IviveChemicalProjectionResponse>
}
catch (ApiException<ExposureSearchIviveChemicalByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIvive.ExposureSearchIviveChemicalByCichemIdAsResult(
    new ExposureSearchIviveChemicalByCichemIdRequest
    {
        CichemId = "CICHEM000255695",
        Projection = IviveChemicalProjection.Detail,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<IviveChemicalProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchIviveChemicalByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureIvive/ExposureSearchIviveChemicalByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[IviveChemicalProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/IviveChemicalProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchIviveChemicalByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchIviveChemicalByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;IviveChemicalProjectionResponse&gt;, ExposureSearchIviveChemicalByCichemIdError&gt;&gt; ExposureSearchIviveChemicalByCichemIdAsResult(ExposureSearchIviveChemicalByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureIviveInVivo

> Source: [ExposureIviveInVivo](src/ChemicalInsightsApi/Api/ExposureIviveInVivo.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;IviveInVivoFullResponse&gt;&gt; ExposureBatchSearchIviveInVivoByCichemId(ExposureBatchSearchIviveInVivoByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemId(
        new ExposureBatchSearchIviveInVivoByCichemIdRequest
        {
            Body = new IviveInVivoBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<IviveInVivoFullResponse>
}
catch (ApiException<ExposureBatchSearchIviveInVivoByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdAsResult(
    new ExposureBatchSearchIviveInVivoByCichemIdRequest
    {
        Body = new IviveInVivoBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<IviveInVivoFullResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchIviveInVivoByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureIviveInVivo/ExposureBatchSearchIviveInVivoByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[IviveInVivoFullResponse](src/ChemicalInsightsApi/Models/IviveInVivoFullResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchIviveInVivoByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchIviveInVivoByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;IviveInVivoFullResponse&gt;, ExposureBatchSearchIviveInVivoByCichemIdError&gt;&gt; ExposureBatchSearchIviveInVivoByCichemIdAsResult(ExposureBatchSearchIviveInVivoByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IviveInVivoListResponse&gt; ExposureListIviveInVivo(ExposureListIviveInVivoRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIviveInVivo.ExposureListIviveInVivo(new ExposureListIviveInVivoRequest());
    // TODO: Handle 'response' of type IviveInVivoListResponse
}
catch (ApiException<ExposureListIviveInVivoError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIviveInVivo.ExposureListIviveInVivoAsResult(new ExposureListIviveInVivoRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IviveInVivoListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListIviveInVivoRequest](src/ChemicalInsightsApi/Requests/ExposureIviveInVivo/ExposureListIviveInVivoRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[IviveInVivoListResponse](src/ChemicalInsightsApi/Models/IviveInVivoListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListIviveInVivoError](src/ChemicalInsightsApi/Errors/ExposureListIviveInVivoError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IviveInVivoListResponse, ExposureListIviveInVivoError&gt;&gt; ExposureListIviveInVivoAsResult(ExposureListIviveInVivoRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;IviveInVivoFullResponse&gt;&gt; ExposureSearchIviveInVivoByCichemId(ExposureSearchIviveInVivoByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemId(
        new ExposureSearchIviveInVivoByCichemIdRequest { CichemId = "CICHEM000255695" });
    // TODO: Handle 'response' of type IReadOnlyList<IviveInVivoFullResponse>
}
catch (ApiException<ExposureSearchIviveInVivoByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdAsResult(
    new ExposureSearchIviveInVivoByCichemIdRequest { CichemId = "CICHEM000255695" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<IviveInVivoFullResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchIviveInVivoByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureIviveInVivo/ExposureSearchIviveInVivoByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[IviveInVivoFullResponse](src/ChemicalInsightsApi/Models/IviveInVivoFullResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchIviveInVivoByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchIviveInVivoByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;IviveInVivoFullResponse&gt;, ExposureSearchIviveInVivoByCichemIdError&gt;&gt; ExposureSearchIviveInVivoByCichemIdAsResult(ExposureSearchIviveInVivoByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureInVitroTk

> Source: [ExposureInVitroTk](src/ChemicalInsightsApi/Api/ExposureInVitroTk.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;InVitroTkFullResponse&gt;&gt; ExposureBatchSearchInVitroTkByCichemId(ExposureBatchSearchInVitroTkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureInVitroTk.ExposureBatchSearchInVitroTkByCichemId(
        new ExposureBatchSearchInVitroTkByCichemIdRequest
        {
            Body = new InVitroTkBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<InVitroTkFullResponse>
}
catch (ApiException<ExposureBatchSearchInVitroTkByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureInVitroTk.ExposureBatchSearchInVitroTkByCichemIdAsResult(
    new ExposureBatchSearchInVitroTkByCichemIdRequest
    {
        Body = new InVitroTkBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<InVitroTkFullResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchInVitroTkByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureInVitroTk/ExposureBatchSearchInVitroTkByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[InVitroTkFullResponse](src/ChemicalInsightsApi/Models/InVitroTkFullResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchInVitroTkByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchInVitroTkByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;InVitroTkFullResponse&gt;, ExposureBatchSearchInVitroTkByCichemIdError&gt;&gt; ExposureBatchSearchInVitroTkByCichemIdAsResult(ExposureBatchSearchInVitroTkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;InVitroTkListResponse&gt; ExposureListInVitroTk(ExposureListInVitroTkRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureInVitroTk.ExposureListInVitroTk(new ExposureListInVitroTkRequest());
    // TODO: Handle 'response' of type InVitroTkListResponse
}
catch (ApiException<ExposureListInVitroTkError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureInVitroTk.ExposureListInVitroTkAsResult(new ExposureListInVitroTkRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type InVitroTkListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListInVitroTkRequest](src/ChemicalInsightsApi/Requests/ExposureInVitroTk/ExposureListInVitroTkRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[InVitroTkListResponse](src/ChemicalInsightsApi/Models/InVitroTkListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListInVitroTkError](src/ChemicalInsightsApi/Errors/ExposureListInVitroTkError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;InVitroTkListResponse, ExposureListInVitroTkError&gt;&gt; ExposureListInVitroTkAsResult(ExposureListInVitroTkRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;InVitroTkFullResponse&gt;&gt; ExposureSearchInVitroTkByCichemId(ExposureSearchInVitroTkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureInVitroTk.ExposureSearchInVitroTkByCichemId(
        new ExposureSearchInVitroTkByCichemIdRequest { CichemId = "CICHEM000255695" });
    // TODO: Handle 'response' of type IReadOnlyList<InVitroTkFullResponse>
}
catch (ApiException<ExposureSearchInVitroTkByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureInVitroTk.ExposureSearchInVitroTkByCichemIdAsResult(
    new ExposureSearchInVitroTkByCichemIdRequest { CichemId = "CICHEM000255695" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<InVitroTkFullResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchInVitroTkByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureInVitroTk/ExposureSearchInVitroTkByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[InVitroTkFullResponse](src/ChemicalInsightsApi/Models/InVitroTkFullResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchInVitroTkByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchInVitroTkByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;InVitroTkFullResponse&gt;, ExposureSearchInVitroTkByCichemIdError&gt;&gt; ExposureSearchInVitroTkByCichemIdAsResult(ExposureSearchInVitroTkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureIntake

> Source: [ExposureIntake](src/ChemicalInsightsApi/Api/ExposureIntake.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;IntakeInferenceFullResponse&gt;&gt; ExposureBatchSearchIntakeInferenceByCichemId(ExposureBatchSearchIntakeInferenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemId(
        new ExposureBatchSearchIntakeInferenceByCichemIdRequest
        {
            Body = new IntakeInferenceBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<IntakeInferenceFullResponse>
}
catch (ApiException<ExposureBatchSearchIntakeInferenceByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdAsResult(
    new ExposureBatchSearchIntakeInferenceByCichemIdRequest
    {
        Body = new IntakeInferenceBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<IntakeInferenceFullResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchIntakeInferenceByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureBatchSearchIntakeInferenceByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[IntakeInferenceFullResponse](src/ChemicalInsightsApi/Models/IntakeInferenceFullResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchIntakeInferenceByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchIntakeInferenceByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;IntakeInferenceFullResponse&gt;, ExposureBatchSearchIntakeInferenceByCichemIdError&gt;&gt; ExposureBatchSearchIntakeInferenceByCichemIdAsResult(ExposureBatchSearchIntakeInferenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IntakePathwayFullSearchResponse&gt; ExposureBatchSearchIntakePathwayByCichemId(ExposureBatchSearchIntakePathwayByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIntake.ExposureBatchSearchIntakePathwayByCichemId(
        new ExposureBatchSearchIntakePathwayByCichemIdRequest
        {
            Body = new IntakePathwayBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IntakePathwayFullSearchResponse
}
catch (ApiException<ExposureBatchSearchIntakePathwayByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdAsResult(
    new ExposureBatchSearchIntakePathwayByCichemIdRequest
    {
        Body = new IntakePathwayBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IntakePathwayFullSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchIntakePathwayByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureBatchSearchIntakePathwayByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[IntakePathwayFullSearchResponse](src/ChemicalInsightsApi/Models/IntakePathwayFullSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchIntakePathwayByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchIntakePathwayByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IntakePathwayFullSearchResponse, ExposureBatchSearchIntakePathwayByCichemIdError&gt;&gt; ExposureBatchSearchIntakePathwayByCichemIdAsResult(ExposureBatchSearchIntakePathwayByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;IntakePredictionLookupProjectionResponse&gt;&gt; ExposureBatchSearchIntakePredictionByCichemId(ExposureBatchSearchIntakePredictionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIntake.ExposureBatchSearchIntakePredictionByCichemId(
        new ExposureBatchSearchIntakePredictionByCichemIdRequest
        {
            Body = new IntakePredictionBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<IntakePredictionLookupProjectionResponse>
}
catch (ApiException<ExposureBatchSearchIntakePredictionByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdAsResult(
    new ExposureBatchSearchIntakePredictionByCichemIdRequest
    {
        Body = new IntakePredictionBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<IntakePredictionLookupProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchIntakePredictionByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureBatchSearchIntakePredictionByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[IntakePredictionLookupProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/IntakePredictionLookupProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchIntakePredictionByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchIntakePredictionByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;IntakePredictionLookupProjectionResponse&gt;, ExposureBatchSearchIntakePredictionByCichemIdError&gt;&gt; ExposureBatchSearchIntakePredictionByCichemIdAsResult(ExposureBatchSearchIntakePredictionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IntakeInferenceListResponse&gt; ExposureListIntakeInference(ExposureListIntakeInferenceRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIntake.ExposureListIntakeInference(new ExposureListIntakeInferenceRequest());
    // TODO: Handle 'response' of type IntakeInferenceListResponse
}
catch (ApiException<ExposureListIntakeInferenceError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIntake.ExposureListIntakeInferenceAsResult(new ExposureListIntakeInferenceRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IntakeInferenceListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListIntakeInferenceRequest](src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureListIntakeInferenceRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[IntakeInferenceListResponse](src/ChemicalInsightsApi/Models/IntakeInferenceListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListIntakeInferenceError](src/ChemicalInsightsApi/Errors/ExposureListIntakeInferenceError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IntakeInferenceListResponse, ExposureListIntakeInferenceError&gt;&gt; ExposureListIntakeInferenceAsResult(ExposureListIntakeInferenceRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IntakePathwayListResponse&gt; ExposureListIntakePathway(ExposureListIntakePathwayRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIntake.ExposureListIntakePathway(new ExposureListIntakePathwayRequest());
    // TODO: Handle 'response' of type IntakePathwayListResponse
}
catch (ApiException<ExposureListIntakePathwayError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIntake.ExposureListIntakePathwayAsResult(new ExposureListIntakePathwayRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IntakePathwayListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListIntakePathwayRequest](src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureListIntakePathwayRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[IntakePathwayListResponse](src/ChemicalInsightsApi/Models/IntakePathwayListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListIntakePathwayError](src/ChemicalInsightsApi/Errors/ExposureListIntakePathwayError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IntakePathwayListResponse, ExposureListIntakePathwayError&gt;&gt; ExposureListIntakePathwayAsResult(ExposureListIntakePathwayRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ExposureIntakePredictionsResponse&gt; ExposureListIntakePrediction(ExposureListIntakePredictionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIntake.ExposureListIntakePrediction(new ExposureListIntakePredictionRequest
    {
        Projection = IntakePredictionListProjection.Seem3ConsensusHisto,
    });
    // TODO: Handle 'response' of type ExposureIntakePredictionsResponse
}
catch (ApiException<ExposureListIntakePredictionError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIntake.ExposureListIntakePredictionAsResult(new ExposureListIntakePredictionRequest
{
    Projection = IntakePredictionListProjection.Seem3ConsensusHisto,
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ExposureIntakePredictionsResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListIntakePredictionRequest](src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureListIntakePredictionRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ExposureIntakePredictionsResponse](src/ChemicalInsightsApi/Models/AnyOf/ExposureIntakePredictionsResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListIntakePredictionError](src/ChemicalInsightsApi/Errors/ExposureListIntakePredictionError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ExposureIntakePredictionsResponse, ExposureListIntakePredictionError&gt;&gt; ExposureListIntakePredictionAsResult(ExposureListIntakePredictionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IntakeSummaryListResponse&gt; ExposureListIntakeSummary(ExposureListIntakeSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIntake.ExposureListIntakeSummary(new ExposureListIntakeSummaryRequest());
    // TODO: Handle 'response' of type IntakeSummaryListResponse
}
catch (ApiException<ExposureListIntakeSummaryError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIntake.ExposureListIntakeSummaryAsResult(new ExposureListIntakeSummaryRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IntakeSummaryListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListIntakeSummaryRequest](src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureListIntakeSummaryRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[IntakeSummaryListResponse](src/ChemicalInsightsApi/Models/IntakeSummaryListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListIntakeSummaryError](src/ChemicalInsightsApi/Errors/ExposureListIntakeSummaryError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IntakeSummaryListResponse, ExposureListIntakeSummaryError&gt;&gt; ExposureListIntakeSummaryAsResult(ExposureListIntakeSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;IntakeInferenceFullResponse&gt;&gt; ExposureSearchIntakeInferenceByCichemId(ExposureSearchIntakeInferenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIntake.ExposureSearchIntakeInferenceByCichemId(
        new ExposureSearchIntakeInferenceByCichemIdRequest { CichemId = "CICHEM000204420" });
    // TODO: Handle 'response' of type IReadOnlyList<IntakeInferenceFullResponse>
}
catch (ApiException<ExposureSearchIntakeInferenceByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIntake.ExposureSearchIntakeInferenceByCichemIdAsResult(
    new ExposureSearchIntakeInferenceByCichemIdRequest { CichemId = "CICHEM000204420" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<IntakeInferenceFullResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchIntakeInferenceByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureSearchIntakeInferenceByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[IntakeInferenceFullResponse](src/ChemicalInsightsApi/Models/IntakeInferenceFullResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchIntakeInferenceByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchIntakeInferenceByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;IntakeInferenceFullResponse&gt;, ExposureSearchIntakeInferenceByCichemIdError&gt;&gt; ExposureSearchIntakeInferenceByCichemIdAsResult(ExposureSearchIntakeInferenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IntakePathwayFullSearchResponse&gt; ExposureSearchIntakePathwayByCichemId(ExposureSearchIntakePathwayByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIntake.ExposureSearchIntakePathwayByCichemId(
        new ExposureSearchIntakePathwayByCichemIdRequest { CichemId = "CICHEM-001" });
    // TODO: Handle 'response' of type IntakePathwayFullSearchResponse
}
catch (ApiException<ExposureSearchIntakePathwayByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIntake.ExposureSearchIntakePathwayByCichemIdAsResult(
    new ExposureSearchIntakePathwayByCichemIdRequest { CichemId = "CICHEM-001" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IntakePathwayFullSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchIntakePathwayByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureSearchIntakePathwayByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[IntakePathwayFullSearchResponse](src/ChemicalInsightsApi/Models/IntakePathwayFullSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchIntakePathwayByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchIntakePathwayByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IntakePathwayFullSearchResponse, ExposureSearchIntakePathwayByCichemIdError&gt;&gt; ExposureSearchIntakePathwayByCichemIdAsResult(ExposureSearchIntakePathwayByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;IntakePredictionLookupProjectionResponse&gt;&gt; ExposureSearchIntakePredictionByCichemId(ExposureSearchIntakePredictionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIntake.ExposureSearchIntakePredictionByCichemId(
        new ExposureSearchIntakePredictionByCichemIdRequest
        {
            CichemId = "CICHEM003268935",
            Projection = IntakePredictionLookupProjection.Seem3ConsensusPathTiles,
        });
    // TODO: Handle 'response' of type IReadOnlyList<IntakePredictionLookupProjectionResponse>
}
catch (ApiException<ExposureSearchIntakePredictionByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIntake.ExposureSearchIntakePredictionByCichemIdAsResult(
    new ExposureSearchIntakePredictionByCichemIdRequest
    {
        CichemId = "CICHEM003268935",
        Projection = IntakePredictionLookupProjection.Seem3ConsensusPathTiles,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<IntakePredictionLookupProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchIntakePredictionByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureSearchIntakePredictionByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[IntakePredictionLookupProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/IntakePredictionLookupProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchIntakePredictionByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchIntakePredictionByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;IntakePredictionLookupProjectionResponse&gt;, ExposureSearchIntakePredictionByCichemIdError&gt;&gt; ExposureSearchIntakePredictionByCichemIdAsResult(ExposureSearchIntakePredictionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;IntakeSummaryResponse&gt;&gt; ExposureSearchIntakeSummaryByCichemId(ExposureSearchIntakeSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureIntake.ExposureSearchIntakeSummaryByCichemId(
        new ExposureSearchIntakeSummaryByCichemIdRequest { CichemId = "CICHEM000225292" });
    // TODO: Handle 'response' of type IReadOnlyList<IntakeSummaryResponse>
}
catch (ApiException<ExposureSearchIntakeSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureIntake.ExposureSearchIntakeSummaryByCichemIdAsResult(
    new ExposureSearchIntakeSummaryByCichemIdRequest { CichemId = "CICHEM000225292" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<IntakeSummaryResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchIntakeSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureSearchIntakeSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[IntakeSummaryResponse](src/ChemicalInsightsApi/Models/IntakeSummaryResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchIntakeSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchIntakeSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;IntakeSummaryResponse&gt;, ExposureSearchIntakeSummaryByCichemIdError&gt;&gt; ExposureSearchIntakeSummaryByCichemIdAsResult(ExposureSearchIntakeSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureListPresence

> Source: [ExposureListPresence](src/ChemicalInsightsApi/Api/ExposureListPresence.cs)

<details>
<summary><code>Task&lt;ListPresenceFullSearchResponse&gt; ExposureBatchSearchListPresenceByCichemId(ExposureBatchSearchListPresenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureListPresence.ExposureBatchSearchListPresenceByCichemId(
        new ExposureBatchSearchListPresenceByCichemIdRequest
        {
            Body = new ListPresenceBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type ListPresenceFullSearchResponse
}
catch (ApiException<ExposureBatchSearchListPresenceByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdAsResult(
    new ExposureBatchSearchListPresenceByCichemIdRequest
    {
        Body = new ListPresenceBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ListPresenceFullSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchListPresenceByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureListPresence/ExposureBatchSearchListPresenceByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ListPresenceFullSearchResponse](src/ChemicalInsightsApi/Models/ListPresenceFullSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchListPresenceByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchListPresenceByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ListPresenceFullSearchResponse, ExposureBatchSearchListPresenceByCichemIdError&gt;&gt; ExposureBatchSearchListPresenceByCichemIdAsResult(ExposureBatchSearchListPresenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ListPresenceListResponse&gt; ExposureListListPresence(ExposureListListPresenceRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureListPresence.ExposureListListPresence(new ExposureListListPresenceRequest());
    // TODO: Handle 'response' of type ListPresenceListResponse
}
catch (ApiException<ExposureListListPresenceError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureListPresence.ExposureListListPresenceAsResult(new ExposureListListPresenceRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ListPresenceListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListListPresenceRequest](src/ChemicalInsightsApi/Requests/ExposureListPresence/ExposureListListPresenceRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ListPresenceListResponse](src/ChemicalInsightsApi/Models/ListPresenceListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListListPresenceError](src/ChemicalInsightsApi/Errors/ExposureListListPresenceError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ListPresenceListResponse, ExposureListListPresenceError&gt;&gt; ExposureListListPresenceAsResult(ExposureListListPresenceRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ListPresenceResponse&gt; ExposureSearchListPresenceByCichemId(ExposureSearchListPresenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureListPresence.ExposureSearchListPresenceByCichemId(
        new ExposureSearchListPresenceByCichemIdRequest { CichemId = "CICHEM-12345" });
    // TODO: Handle 'response' of type ListPresenceResponse
}
catch (ApiException<ExposureSearchListPresenceByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureListPresence.ExposureSearchListPresenceByCichemIdAsResult(
    new ExposureSearchListPresenceByCichemIdRequest { CichemId = "CICHEM-12345" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ListPresenceResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchListPresenceByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureListPresence/ExposureSearchListPresenceByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ListPresenceResponse](src/ChemicalInsightsApi/Models/ListPresenceResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchListPresenceByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchListPresenceByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ListPresenceResponse, ExposureSearchListPresenceByCichemIdError&gt;&gt; ExposureSearchListPresenceByCichemIdAsResult(ExposureSearchListPresenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureMedia

> Source: [ExposureMedia](src/ChemicalInsightsApi/Api/ExposureMedia.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;SampleSummaryProjectionResponse&gt;&gt; ExposureBatchSearchSampleSummaryByCichemId(ExposureBatchSearchSampleSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureMedia.ExposureBatchSearchSampleSummaryByCichemId(
        new ExposureBatchSearchSampleSummaryByCichemIdRequest
        {
            Projection = SampleSummaryProjection.Detail,
            Body = new SampleSummaryBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<SampleSummaryProjectionResponse>
}
catch (ApiException<ExposureBatchSearchSampleSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdAsResult(
    new ExposureBatchSearchSampleSummaryByCichemIdRequest
    {
        Projection = SampleSummaryProjection.Detail,
        Body = new SampleSummaryBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<SampleSummaryProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchSampleSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureBatchSearchSampleSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[SampleSummaryProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/SampleSummaryProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchSampleSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchSampleSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;SampleSummaryProjectionResponse&gt;, ExposureBatchSearchSampleSummaryByCichemIdError&gt;&gt; ExposureBatchSearchSampleSummaryByCichemIdAsResult(ExposureBatchSearchSampleSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;StudyDetectionProjectionResponse&gt;&gt; ExposureBatchSearchStudyDetectionByCichemId(ExposureBatchSearchStudyDetectionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureMedia.ExposureBatchSearchStudyDetectionByCichemId(
        new ExposureBatchSearchStudyDetectionByCichemIdRequest
        {
            Projection = StudyDetectionProjection.Detail,
            Body = new StudyDetectionBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<StudyDetectionProjectionResponse>
}
catch (ApiException<ExposureBatchSearchStudyDetectionByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdAsResult(
    new ExposureBatchSearchStudyDetectionByCichemIdRequest
    {
        Projection = StudyDetectionProjection.Detail,
        Body = new StudyDetectionBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<StudyDetectionProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchStudyDetectionByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureBatchSearchStudyDetectionByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[StudyDetectionProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/StudyDetectionProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchStudyDetectionByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchStudyDetectionByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;StudyDetectionProjectionResponse&gt;, ExposureBatchSearchStudyDetectionByCichemIdError&gt;&gt; ExposureBatchSearchStudyDetectionByCichemIdAsResult(ExposureBatchSearchStudyDetectionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;MediaResponse&gt;&gt; ExposureGetMediaByCichemId(ExposureGetMediaByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureMedia.ExposureGetMediaByCichemId(new ExposureGetMediaByCichemIdRequest
    {
        CichemId = "CICHEM000200063",
    });
    // TODO: Handle 'response' of type IReadOnlyList<MediaResponse>
}
catch (ApiException<ExposureGetMediaByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureMedia.ExposureGetMediaByCichemIdAsResult(new ExposureGetMediaByCichemIdRequest
{
    CichemId = "CICHEM000200063",
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<MediaResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureGetMediaByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureGetMediaByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[MediaResponse](src/ChemicalInsightsApi/Models/MediaResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureGetMediaByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureGetMediaByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;MediaResponse&gt;, ExposureGetMediaByCichemIdError&gt;&gt; ExposureGetMediaByCichemIdAsResult(ExposureGetMediaByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;SampleSummaryProjectionResponse&gt;&gt; ExposureGetSampleSummaryByCichemId(ExposureGetSampleSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureMedia.ExposureGetSampleSummaryByCichemId(
        new ExposureGetSampleSummaryByCichemIdRequest
        {
            CichemId = "DTXCID...",
            Projection = SampleSummaryProjection.Detail,
        });
    // TODO: Handle 'response' of type IReadOnlyList<SampleSummaryProjectionResponse>
}
catch (ApiException<ExposureGetSampleSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureMedia.ExposureGetSampleSummaryByCichemIdAsResult(
    new ExposureGetSampleSummaryByCichemIdRequest
    {
        CichemId = "DTXCID...",
        Projection = SampleSummaryProjection.Detail,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<SampleSummaryProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureGetSampleSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureGetSampleSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[SampleSummaryProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/SampleSummaryProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureGetSampleSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureGetSampleSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;SampleSummaryProjectionResponse&gt;, ExposureGetSampleSummaryByCichemIdError&gt;&gt; ExposureGetSampleSummaryByCichemIdAsResult(ExposureGetSampleSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;StudyDetectionProjectionResponse&gt;&gt; ExposureGetStudyDetectionByCichemId(ExposureGetStudyDetectionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureMedia.ExposureGetStudyDetectionByCichemId(
        new ExposureGetStudyDetectionByCichemIdRequest
        {
            CichemId = "DTXCID...",
            Projection = StudyDetectionProjection.Detail,
        });
    // TODO: Handle 'response' of type IReadOnlyList<StudyDetectionProjectionResponse>
}
catch (ApiException<ExposureGetStudyDetectionByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureMedia.ExposureGetStudyDetectionByCichemIdAsResult(
    new ExposureGetStudyDetectionByCichemIdRequest
    {
        CichemId = "DTXCID...",
        Projection = StudyDetectionProjection.Detail,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<StudyDetectionProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureGetStudyDetectionByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureGetStudyDetectionByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[StudyDetectionProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/StudyDetectionProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureGetStudyDetectionByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureGetStudyDetectionByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;StudyDetectionProjectionResponse&gt;, ExposureGetStudyDetectionByCichemIdError&gt;&gt; ExposureGetStudyDetectionByCichemIdAsResult(ExposureGetStudyDetectionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;MediaResponse&gt;&gt; ExposureListMedia(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureMedia.ExposureListMedia();
    // TODO: Handle 'response' of type IReadOnlyList<MediaResponse>
}
catch (ApiException<ExposureListMediaError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureMedia.ExposureListMediaAsResult();
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<MediaResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[MediaResponse](src/ChemicalInsightsApi/Models/MediaResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListMediaError](src/ChemicalInsightsApi/Errors/ExposureListMediaError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;MediaResponse&gt;, ExposureListMediaError&gt;&gt; ExposureListMediaAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;SampleSummaryListResponse&gt; ExposureListSampleSummary(ExposureListSampleSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureMedia.ExposureListSampleSummary(new ExposureListSampleSummaryRequest());
    // TODO: Handle 'response' of type SampleSummaryListResponse
}
catch (ApiException<ExposureListSampleSummaryError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureMedia.ExposureListSampleSummaryAsResult(new ExposureListSampleSummaryRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type SampleSummaryListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListSampleSummaryRequest](src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureListSampleSummaryRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[SampleSummaryListResponse](src/ChemicalInsightsApi/Models/SampleSummaryListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListSampleSummaryError](src/ChemicalInsightsApi/Errors/ExposureListSampleSummaryError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;SampleSummaryListResponse, ExposureListSampleSummaryError&gt;&gt; ExposureListSampleSummaryAsResult(ExposureListSampleSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;StudyDetectionListResponse&gt; ExposureListStudyDetection(ExposureListStudyDetectionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureMedia.ExposureListStudyDetection(new ExposureListStudyDetectionRequest());
    // TODO: Handle 'response' of type StudyDetectionListResponse
}
catch (ApiException<ExposureListStudyDetectionError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureMedia.ExposureListStudyDetectionAsResult(new ExposureListStudyDetectionRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type StudyDetectionListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListStudyDetectionRequest](src/ChemicalInsightsApi/Requests/ExposureMedia/ExposureListStudyDetectionRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[StudyDetectionListResponse](src/ChemicalInsightsApi/Models/StudyDetectionListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListStudyDetectionError](src/ChemicalInsightsApi/Errors/ExposureListStudyDetectionError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;StudyDetectionListResponse, ExposureListStudyDetectionError&gt;&gt; ExposureListStudyDetectionAsResult(ExposureListStudyDetectionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureProducts

> Source: [ExposureProducts](src/ChemicalInsightsApi/Api/ExposureProducts.cs)

<details>
<summary><code>Task&lt;ProductCategoryFullSearchResponse&gt; ExposureBatchSearchProductCategoryByCichemId(ExposureBatchSearchProductCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureProducts.ExposureBatchSearchProductCategoryByCichemId(
        new ExposureBatchSearchProductCategoryByCichemIdRequest
        {
            Body = new ProductCategoryBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type ProductCategoryFullSearchResponse
}
catch (ApiException<ExposureBatchSearchProductCategoryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdAsResult(
    new ExposureBatchSearchProductCategoryByCichemIdRequest
    {
        Body = new ProductCategoryBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ProductCategoryFullSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchProductCategoryByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureProducts/ExposureBatchSearchProductCategoryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ProductCategoryFullSearchResponse](src/ChemicalInsightsApi/Models/ProductCategoryFullSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchProductCategoryByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchProductCategoryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ProductCategoryFullSearchResponse, ExposureBatchSearchProductCategoryByCichemIdError&gt;&gt; ExposureBatchSearchProductCategoryByCichemIdAsResult(ExposureBatchSearchProductCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ProductCompositionFullSearchResponse&gt; ExposureBatchSearchProductCompositionByCichemId(ExposureBatchSearchProductCompositionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureProducts.ExposureBatchSearchProductCompositionByCichemId(
        new ExposureBatchSearchProductCompositionByCichemIdRequest
        {
            Body = new ProductCompositionBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type ProductCompositionFullSearchResponse
}
catch (ApiException<ExposureBatchSearchProductCompositionByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdAsResult(
    new ExposureBatchSearchProductCompositionByCichemIdRequest
    {
        Body = new ProductCompositionBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ProductCompositionFullSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureBatchSearchProductCompositionByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureProducts/ExposureBatchSearchProductCompositionByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ProductCompositionFullSearchResponse](src/ChemicalInsightsApi/Models/ProductCompositionFullSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureBatchSearchProductCompositionByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureBatchSearchProductCompositionByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ProductCompositionFullSearchResponse, ExposureBatchSearchProductCompositionByCichemIdError&gt;&gt; ExposureBatchSearchProductCompositionByCichemIdAsResult(ExposureBatchSearchProductCompositionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ProductCategoryListResponse&gt; ExposureListProductCategory(ExposureListProductCategoryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureProducts.ExposureListProductCategory(new ExposureListProductCategoryRequest());
    // TODO: Handle 'response' of type ProductCategoryListResponse
}
catch (ApiException<ExposureListProductCategoryError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureProducts.ExposureListProductCategoryAsResult(
    new ExposureListProductCategoryRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ProductCategoryListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListProductCategoryRequest](src/ChemicalInsightsApi/Requests/ExposureProducts/ExposureListProductCategoryRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ProductCategoryListResponse](src/ChemicalInsightsApi/Models/ProductCategoryListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListProductCategoryError](src/ChemicalInsightsApi/Errors/ExposureListProductCategoryError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ProductCategoryListResponse, ExposureListProductCategoryError&gt;&gt; ExposureListProductCategoryAsResult(ExposureListProductCategoryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ProductCompositionListResponse&gt; ExposureListProductComposition(ExposureListProductCompositionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureProducts.ExposureListProductComposition(
        new ExposureListProductCompositionRequest());
    // TODO: Handle 'response' of type ProductCompositionListResponse
}
catch (ApiException<ExposureListProductCompositionError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureProducts.ExposureListProductCompositionAsResult(
    new ExposureListProductCompositionRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ProductCompositionListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListProductCompositionRequest](src/ChemicalInsightsApi/Requests/ExposureProducts/ExposureListProductCompositionRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ProductCompositionListResponse](src/ChemicalInsightsApi/Models/ProductCompositionListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListProductCompositionError](src/ChemicalInsightsApi/Errors/ExposureListProductCompositionError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ProductCompositionListResponse, ExposureListProductCompositionError&gt;&gt; ExposureListProductCompositionAsResult(ExposureListProductCompositionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ProductCategoryResponse&gt; ExposureSearchProductCategoryByCichemId(ExposureSearchProductCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureProducts.ExposureSearchProductCategoryByCichemId(
        new ExposureSearchProductCategoryByCichemIdRequest { CichemId = "CICHEM-12345" });
    // TODO: Handle 'response' of type ProductCategoryResponse
}
catch (ApiException<ExposureSearchProductCategoryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureProducts.ExposureSearchProductCategoryByCichemIdAsResult(
    new ExposureSearchProductCategoryByCichemIdRequest { CichemId = "CICHEM-12345" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ProductCategoryResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchProductCategoryByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureProducts/ExposureSearchProductCategoryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ProductCategoryResponse](src/ChemicalInsightsApi/Models/ProductCategoryResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchProductCategoryByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchProductCategoryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ProductCategoryResponse, ExposureSearchProductCategoryByCichemIdError&gt;&gt; ExposureSearchProductCategoryByCichemIdAsResult(ExposureSearchProductCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ProductCompositionResponse&gt; ExposureSearchProductCompositionByCichemId(ExposureSearchProductCompositionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureProducts.ExposureSearchProductCompositionByCichemId(
        new ExposureSearchProductCompositionByCichemIdRequest { CichemId = "CICHEM-12345" });
    // TODO: Handle 'response' of type ProductCompositionResponse
}
catch (ApiException<ExposureSearchProductCompositionByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureProducts.ExposureSearchProductCompositionByCichemIdAsResult(
    new ExposureSearchProductCompositionByCichemIdRequest { CichemId = "CICHEM-12345" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ProductCompositionResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchProductCompositionByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureProducts/ExposureSearchProductCompositionByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ProductCompositionResponse](src/ChemicalInsightsApi/Models/ProductCompositionResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchProductCompositionByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchProductCompositionByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ProductCompositionResponse, ExposureSearchProductCompositionByCichemIdError&gt;&gt; ExposureSearchProductCompositionByCichemIdAsResult(ExposureSearchProductCompositionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureTkSummary

> Source: [ExposureTkSummary](src/ChemicalInsightsApi/Api/ExposureTkSummary.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HttkMetricsResponse&gt;&gt; ExposureListTkExecSummary(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureTkSummary.ExposureListTkExecSummary();
    // TODO: Handle 'response' of type IReadOnlyList<HttkMetricsResponse>
}
catch (ApiException<ExposureListTkExecSummaryError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureTkSummary.ExposureListTkExecSummaryAsResult();
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HttkMetricsResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HttkMetricsResponse](src/ChemicalInsightsApi/Models/HttkMetricsResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListTkExecSummaryError](src/ChemicalInsightsApi/Errors/ExposureListTkExecSummaryError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HttkMetricsResponse&gt;, ExposureListTkExecSummaryError&gt;&gt; ExposureListTkExecSummaryAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;TkExecSummaryResponse&gt;&gt; ExposureSearchTkExecSummaryByCichemId(ExposureSearchTkExecSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureTkSummary.ExposureSearchTkExecSummaryByCichemId(
        new ExposureSearchTkExecSummaryByCichemIdRequest { CichemId = "CICHEM000255273" });
    // TODO: Handle 'response' of type IReadOnlyList<TkExecSummaryResponse>
}
catch (ApiException<ExposureSearchTkExecSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdAsResult(
    new ExposureSearchTkExecSummaryByCichemIdRequest { CichemId = "CICHEM000255273" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<TkExecSummaryResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchTkExecSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureTkSummary/ExposureSearchTkExecSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[TkExecSummaryResponse](src/ChemicalInsightsApi/Models/TkExecSummaryResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchTkExecSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchTkExecSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;TkExecSummaryResponse&gt;, ExposureSearchTkExecSummaryByCichemIdError&gt;&gt; ExposureSearchTkExecSummaryByCichemIdAsResult(ExposureSearchTkExecSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureUseDefinitions

> Source: [ExposureUseDefinitions](src/ChemicalInsightsApi/Api/ExposureUseDefinitions.cs)

<details>
<summary><code>Task&lt;FunctionCategoryDefinitionListResponse&gt; ExposureListFunctionCategoryDefinition(ExposureListFunctionCategoryDefinitionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureUseDefinitions.ExposureListFunctionCategoryDefinition(
        new ExposureListFunctionCategoryDefinitionRequest());
    // TODO: Handle 'response' of type FunctionCategoryDefinitionListResponse
}
catch (ApiException<ExposureListFunctionCategoryDefinitionError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionAsResult(
    new ExposureListFunctionCategoryDefinitionRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type FunctionCategoryDefinitionListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListFunctionCategoryDefinitionRequest](src/ChemicalInsightsApi/Requests/ExposureUseDefinitions/ExposureListFunctionCategoryDefinitionRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[FunctionCategoryDefinitionListResponse](src/ChemicalInsightsApi/Models/FunctionCategoryDefinitionListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListFunctionCategoryDefinitionError](src/ChemicalInsightsApi/Errors/ExposureListFunctionCategoryDefinitionError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;FunctionCategoryDefinitionListResponse, ExposureListFunctionCategoryDefinitionError&gt;&gt; ExposureListFunctionCategoryDefinitionAsResult(ExposureListFunctionCategoryDefinitionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ListPresenceKeywordDefinitionListResponse&gt; ExposureListListPresenceKeywordDefinition(ExposureListListPresenceKeywordDefinitionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureUseDefinitions.ExposureListListPresenceKeywordDefinition(
        new ExposureListListPresenceKeywordDefinitionRequest());
    // TODO: Handle 'response' of type ListPresenceKeywordDefinitionListResponse
}
catch (ApiException<ExposureListListPresenceKeywordDefinitionError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionAsResult(
    new ExposureListListPresenceKeywordDefinitionRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ListPresenceKeywordDefinitionListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListListPresenceKeywordDefinitionRequest](src/ChemicalInsightsApi/Requests/ExposureUseDefinitions/ExposureListListPresenceKeywordDefinitionRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ListPresenceKeywordDefinitionListResponse](src/ChemicalInsightsApi/Models/ListPresenceKeywordDefinitionListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListListPresenceKeywordDefinitionError](src/ChemicalInsightsApi/Errors/ExposureListListPresenceKeywordDefinitionError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ListPresenceKeywordDefinitionListResponse, ExposureListListPresenceKeywordDefinitionError&gt;&gt; ExposureListListPresenceKeywordDefinitionAsResult(ExposureListListPresenceKeywordDefinitionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;PucDefinitionListResponse&gt; ExposureListPucDefinition(ExposureListPucDefinitionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureUseDefinitions.ExposureListPucDefinition(
        new ExposureListPucDefinitionRequest());
    // TODO: Handle 'response' of type PucDefinitionListResponse
}
catch (ApiException<ExposureListPucDefinitionError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureUseDefinitions.ExposureListPucDefinitionAsResult(
    new ExposureListPucDefinitionRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type PucDefinitionListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureListPucDefinitionRequest](src/ChemicalInsightsApi/Requests/ExposureUseDefinitions/ExposureListPucDefinitionRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[PucDefinitionListResponse](src/ChemicalInsightsApi/Models/PucDefinitionListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureListPucDefinitionError](src/ChemicalInsightsApi/Errors/ExposureListPucDefinitionError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;PucDefinitionListResponse, ExposureListPucDefinitionError&gt;&gt; ExposureListPucDefinitionAsResult(ExposureListPucDefinitionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;FunctionCategoryDefinitionDetailSearchResponse&gt; ExposureSearchFunctionCategoryDefinitionByFunctionCategory(ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategory(
        new ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest
        {
            FunctionCategory = "Adhesives and Sealants",
        });
    // TODO: Handle 'response' of type FunctionCategoryDefinitionDetailSearchResponse
}
catch (ApiException<ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryAsResult(
    new ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest
    {
        FunctionCategory = "Adhesives and Sealants",
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type FunctionCategoryDefinitionDetailSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest](src/ChemicalInsightsApi/Requests/ExposureUseDefinitions/ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[FunctionCategoryDefinitionDetailSearchResponse](src/ChemicalInsightsApi/Models/FunctionCategoryDefinitionDetailSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError](src/ChemicalInsightsApi/Errors/ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;FunctionCategoryDefinitionDetailSearchResponse, ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError&gt;&gt; ExposureSearchFunctionCategoryDefinitionByFunctionCategoryAsResult(ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ListPresenceKeywordDefinitionDetailSearchResponse&gt; ExposureSearchListPresenceKeywordDefinitionByKeyword(ExposureSearchListPresenceKeywordDefinitionByKeywordRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeyword(
        new ExposureSearchListPresenceKeywordDefinitionByKeywordRequest { Keyword = "Cosmetics" });
    // TODO: Handle 'response' of type ListPresenceKeywordDefinitionDetailSearchResponse
}
catch (ApiException<ExposureSearchListPresenceKeywordDefinitionByKeywordError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordAsResult(
    new ExposureSearchListPresenceKeywordDefinitionByKeywordRequest { Keyword = "Cosmetics" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ListPresenceKeywordDefinitionDetailSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchListPresenceKeywordDefinitionByKeywordRequest](src/ChemicalInsightsApi/Requests/ExposureUseDefinitions/ExposureSearchListPresenceKeywordDefinitionByKeywordRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ListPresenceKeywordDefinitionDetailSearchResponse](src/ChemicalInsightsApi/Models/ListPresenceKeywordDefinitionDetailSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchListPresenceKeywordDefinitionByKeywordError](src/ChemicalInsightsApi/Errors/ExposureSearchListPresenceKeywordDefinitionByKeywordError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ListPresenceKeywordDefinitionDetailSearchResponse, ExposureSearchListPresenceKeywordDefinitionByKeywordError&gt;&gt; ExposureSearchListPresenceKeywordDefinitionByKeywordAsResult(ExposureSearchListPresenceKeywordDefinitionByKeywordRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;PucDefinitionDetailSearchResponse&gt; ExposureSearchPucDefinitionByPucShort(ExposureSearchPucDefinitionByPucShortRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShort(
        new ExposureSearchPucDefinitionByPucShortRequest
        {
            PucShort = "Arts, Crafts, and Office Supplies_art and craft supplies_paints and finishes",
        });
    // TODO: Handle 'response' of type PucDefinitionDetailSearchResponse
}
catch (ApiException<ExposureSearchPucDefinitionByPucShortError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortAsResult(
    new ExposureSearchPucDefinitionByPucShortRequest
    {
        PucShort = "Arts, Crafts, and Office Supplies_art and craft supplies_paints and finishes",
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type PucDefinitionDetailSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchPucDefinitionByPucShortRequest](src/ChemicalInsightsApi/Requests/ExposureUseDefinitions/ExposureSearchPucDefinitionByPucShortRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[PucDefinitionDetailSearchResponse](src/ChemicalInsightsApi/Models/PucDefinitionDetailSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchPucDefinitionByPucShortError](src/ChemicalInsightsApi/Errors/ExposureSearchPucDefinitionByPucShortError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;PucDefinitionDetailSearchResponse, ExposureSearchPucDefinitionByPucShortError&gt;&gt; ExposureSearchPucDefinitionByPucShortAsResult(ExposureSearchPucDefinitionByPucShortRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## ExposureUseSummary

> Source: [ExposureUseSummary](src/ChemicalInsightsApi/Api/ExposureUseSummary.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;UseSummaryResponse&gt;&gt; ExposureSearchUseSummaryByCichemId(ExposureSearchUseSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.ExposureUseSummary.ExposureSearchUseSummaryByCichemId(
        new ExposureSearchUseSummaryByCichemIdRequest { CichemId = "CICHEM000225292" });
    // TODO: Handle 'response' of type IReadOnlyList<UseSummaryResponse>
}
catch (ApiException<ExposureSearchUseSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.ExposureUseSummary.ExposureSearchUseSummaryByCichemIdAsResult(
    new ExposureSearchUseSummaryByCichemIdRequest { CichemId = "CICHEM000225292" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<UseSummaryResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[ExposureSearchUseSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/ExposureUseSummary/ExposureSearchUseSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[UseSummaryResponse](src/ChemicalInsightsApi/Models/UseSummaryResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[ExposureSearchUseSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/ExposureSearchUseSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;UseSummaryResponse&gt;, ExposureSearchUseSummaryByCichemIdError&gt;&gt; ExposureSearchUseSummaryByCichemIdAsResult(ExposureSearchUseSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssayAnnotation

> Source: [HazardAssayAnnotation](src/ChemicalInsightsApi/Api/HazardAssayAnnotation.cs)

<details>
<summary><code>Task&lt;AssayAnnotationListResponse&gt; HazardListAssayAnnotation(HazardListAssayAnnotationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayAnnotation.HazardListAssayAnnotation(new HazardListAssayAnnotationRequest
    {
        Limit = 1000,
    });
    // TODO: Handle 'response' of type AssayAnnotationListResponse
}
catch (ApiException<HazardListAssayAnnotationError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayAnnotation.HazardListAssayAnnotationAsResult(new HazardListAssayAnnotationRequest
{
    Limit = 1000,
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type AssayAnnotationListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListAssayAnnotationRequest](src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardListAssayAnnotationRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[AssayAnnotationListResponse](src/ChemicalInsightsApi/Models/AssayAnnotationListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListAssayAnnotationError](src/ChemicalInsightsApi/Errors/HazardListAssayAnnotationError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;AssayAnnotationListResponse, HazardListAssayAnnotationError&gt;&gt; HazardListAssayAnnotationAsResult(HazardListAssayAnnotationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;AssayListListResponse&gt; HazardListAssayList(HazardListAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayAnnotation.HazardListAssayList(new HazardListAssayListRequest
    {
        Limit = 1000,
    });
    // TODO: Handle 'response' of type AssayListListResponse
}
catch (ApiException<HazardListAssayListError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayAnnotation.HazardListAssayListAsResult(new HazardListAssayListRequest
{
    Limit = 1000,
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type AssayListListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListAssayListRequest](src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardListAssayListRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[AssayListListResponse](src/ChemicalInsightsApi/Models/AssayListListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListAssayListError](src/ChemicalInsightsApi/Errors/HazardListAssayListError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;AssayListListResponse, HazardListAssayListError&gt;&gt; HazardListAssayListAsResult(HazardListAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;AssayAnnotationSearchResponse&gt; HazardSearchAssayAnnotationByAeid(HazardSearchAssayAnnotationByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayAnnotation.HazardSearchAssayAnnotationByAeid(
        new HazardSearchAssayAnnotationByAeidRequest { Aeid = 2112 });
    // TODO: Handle 'response' of type AssayAnnotationSearchResponse
}
catch (ApiException<HazardSearchAssayAnnotationByAeidError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidAsResult(
    new HazardSearchAssayAnnotationByAeidRequest { Aeid = 2112 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type AssayAnnotationSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchAssayAnnotationByAeidRequest](src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayAnnotationByAeidRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[AssayAnnotationSearchResponse](src/ChemicalInsightsApi/Models/AssayAnnotationSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchAssayAnnotationByAeidError](src/ChemicalInsightsApi/Errors/HazardSearchAssayAnnotationByAeidError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAeidError&gt;&gt; HazardSearchAssayAnnotationByAeidAsResult(HazardSearchAssayAnnotationByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;AssayAnnotationSearchResponse&gt; HazardSearchAssayAnnotationByAssayName(HazardSearchAssayAnnotationByAssayNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayName(
        new HazardSearchAssayAnnotationByAssayNameRequest { AssayName = "TOX21_AChE_Fluor_Antagonist" });
    // TODO: Handle 'response' of type AssayAnnotationSearchResponse
}
catch (ApiException<HazardSearchAssayAnnotationByAssayNameError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameAsResult(
    new HazardSearchAssayAnnotationByAssayNameRequest { AssayName = "TOX21_AChE_Fluor_Antagonist" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type AssayAnnotationSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchAssayAnnotationByAssayNameRequest](src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayAnnotationByAssayNameRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[AssayAnnotationSearchResponse](src/ChemicalInsightsApi/Models/AssayAnnotationSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchAssayAnnotationByAssayNameError](src/ChemicalInsightsApi/Errors/HazardSearchAssayAnnotationByAssayNameError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAssayNameError&gt;&gt; HazardSearchAssayAnnotationByAssayNameAsResult(HazardSearchAssayAnnotationByAssayNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;AssayAnnotationSearchResponse&gt; HazardSearchAssayAnnotationByNcbiTaxonId(HazardSearchAssayAnnotationByNcbiTaxonIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonId(
        new HazardSearchAssayAnnotationByNcbiTaxonIdRequest { NcbiTaxonId = 9606 });
    // TODO: Handle 'response' of type AssayAnnotationSearchResponse
}
catch (ApiException<HazardSearchAssayAnnotationByNcbiTaxonIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdAsResult(
    new HazardSearchAssayAnnotationByNcbiTaxonIdRequest { NcbiTaxonId = 9606 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type AssayAnnotationSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchAssayAnnotationByNcbiTaxonIdRequest](src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayAnnotationByNcbiTaxonIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[AssayAnnotationSearchResponse](src/ChemicalInsightsApi/Models/AssayAnnotationSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchAssayAnnotationByNcbiTaxonIdError](src/ChemicalInsightsApi/Errors/HazardSearchAssayAnnotationByNcbiTaxonIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByNcbiTaxonIdError&gt;&gt; HazardSearchAssayAnnotationByNcbiTaxonIdAsResult(HazardSearchAssayAnnotationByNcbiTaxonIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;AssayAnnotationSearchResponse&gt; HazardSearchAssayAnnotationByOfficialSymbol(HazardSearchAssayAnnotationByOfficialSymbolRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbol(
        new HazardSearchAssayAnnotationByOfficialSymbolRequest { Symbol = "ACHE" });
    // TODO: Handle 'response' of type AssayAnnotationSearchResponse
}
catch (ApiException<HazardSearchAssayAnnotationByOfficialSymbolError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolAsResult(
    new HazardSearchAssayAnnotationByOfficialSymbolRequest { Symbol = "ACHE" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type AssayAnnotationSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchAssayAnnotationByOfficialSymbolRequest](src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayAnnotationByOfficialSymbolRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[AssayAnnotationSearchResponse](src/ChemicalInsightsApi/Models/AssayAnnotationSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchAssayAnnotationByOfficialSymbolError](src/ChemicalInsightsApi/Errors/HazardSearchAssayAnnotationByOfficialSymbolError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByOfficialSymbolError&gt;&gt; HazardSearchAssayAnnotationByOfficialSymbolAsResult(HazardSearchAssayAnnotationByOfficialSymbolRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;AssayAnnotationSearchResponse&gt; HazardSearchAssayAnnotationByTissue(HazardSearchAssayAnnotationByTissueRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayAnnotation.HazardSearchAssayAnnotationByTissue(
        new HazardSearchAssayAnnotationByTissueRequest { Tissue = "bone" });
    // TODO: Handle 'response' of type AssayAnnotationSearchResponse
}
catch (ApiException<HazardSearchAssayAnnotationByTissueError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueAsResult(
    new HazardSearchAssayAnnotationByTissueRequest { Tissue = "bone" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type AssayAnnotationSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchAssayAnnotationByTissueRequest](src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayAnnotationByTissueRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[AssayAnnotationSearchResponse](src/ChemicalInsightsApi/Models/AssayAnnotationSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchAssayAnnotationByTissueError](src/ChemicalInsightsApi/Errors/HazardSearchAssayAnnotationByTissueError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByTissueError&gt;&gt; HazardSearchAssayAnnotationByTissueAsResult(HazardSearchAssayAnnotationByTissueRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;AssayListSearchResponse&gt; HazardSearchAssayListByAeid(HazardSearchAssayListByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayAnnotation.HazardSearchAssayListByAeid(new HazardSearchAssayListByAeidRequest
    {
        Aeid = 1378,
    });
    // TODO: Handle 'response' of type AssayListSearchResponse
}
catch (ApiException<HazardSearchAssayListByAeidError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayAnnotation.HazardSearchAssayListByAeidAsResult(
    new HazardSearchAssayListByAeidRequest { Aeid = 1378 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type AssayListSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchAssayListByAeidRequest](src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayListByAeidRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[AssayListSearchResponse](src/ChemicalInsightsApi/Models/AssayListSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchAssayListByAeidError](src/ChemicalInsightsApi/Errors/HazardSearchAssayListByAeidError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;AssayListSearchResponse, HazardSearchAssayListByAeidError&gt;&gt; HazardSearchAssayListByAeidAsResult(HazardSearchAssayListByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;AssayListSearchResponse&gt; HazardSearchAssayListByName(HazardSearchAssayListByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayAnnotation.HazardSearchAssayListByName(new HazardSearchAssayListByNameRequest
    {
        Name = "Developmental Toxicity",
    });
    // TODO: Handle 'response' of type AssayListSearchResponse
}
catch (ApiException<HazardSearchAssayListByNameError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayAnnotation.HazardSearchAssayListByNameAsResult(
    new HazardSearchAssayListByNameRequest { Name = "Developmental Toxicity" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type AssayListSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchAssayListByNameRequest](src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayListByNameRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[AssayListSearchResponse](src/ChemicalInsightsApi/Models/AssayListSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchAssayListByNameError](src/ChemicalInsightsApi/Errors/HazardSearchAssayListByNameError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;AssayListSearchResponse, HazardSearchAssayListByNameError&gt;&gt; HazardSearchAssayListByNameAsResult(HazardSearchAssayListByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssayBioactivity

> Source: [HazardAssayBioactivity](src/ChemicalInsightsApi/Api/HazardAssayBioactivity.cs)

<details>
<summary><code>Task&lt;BioactivityListResponse&gt; HazardListBioactivity(HazardListBioactivityRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayBioactivity.HazardListBioactivity(new HazardListBioactivityRequest
    {
        Limit = 1000,
    });
    // TODO: Handle 'response' of type BioactivityListResponse
}
catch (ApiException<HazardListBioactivityError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayBioactivity.HazardListBioactivityAsResult(new HazardListBioactivityRequest
{
    Limit = 1000,
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type BioactivityListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListBioactivityRequest](src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardListBioactivityRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[BioactivityListResponse](src/ChemicalInsightsApi/Models/BioactivityListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListBioactivityError](src/ChemicalInsightsApi/Errors/HazardListBioactivityError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;BioactivityListResponse, HazardListBioactivityError&gt;&gt; HazardListBioactivityAsResult(HazardListBioactivityRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;BioactivityAssayListListResponse&gt; HazardListBioactivityAssayList(HazardListBioactivityAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayBioactivity.HazardListBioactivityAssayList(
        new HazardListBioactivityAssayListRequest { Limit = 1000 });
    // TODO: Handle 'response' of type BioactivityAssayListListResponse
}
catch (ApiException<HazardListBioactivityAssayListError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayBioactivity.HazardListBioactivityAssayListAsResult(
    new HazardListBioactivityAssayListRequest { Limit = 1000 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type BioactivityAssayListListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListBioactivityAssayListRequest](src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardListBioactivityAssayListRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[BioactivityAssayListListResponse](src/ChemicalInsightsApi/Models/BioactivityAssayListListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListBioactivityAssayListError](src/ChemicalInsightsApi/Errors/HazardListBioactivityAssayListError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;BioactivityAssayListListResponse, HazardListBioactivityAssayListError&gt;&gt; HazardListBioactivityAssayListAsResult(HazardListBioactivityAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;BioactivitySummaryListResponse&gt; HazardListBioactivitySummary(HazardListBioactivitySummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayBioactivity.HazardListBioactivitySummary(
        new HazardListBioactivitySummaryRequest { Limit = 1000 });
    // TODO: Handle 'response' of type BioactivitySummaryListResponse
}
catch (ApiException<HazardListBioactivitySummaryError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayBioactivity.HazardListBioactivitySummaryAsResult(
    new HazardListBioactivitySummaryRequest { Limit = 1000 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type BioactivitySummaryListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListBioactivitySummaryRequest](src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardListBioactivitySummaryRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[BioactivitySummaryListResponse](src/ChemicalInsightsApi/Models/BioactivitySummaryListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListBioactivitySummaryError](src/ChemicalInsightsApi/Errors/HazardListBioactivitySummaryError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;BioactivitySummaryListResponse, HazardListBioactivitySummaryError&gt;&gt; HazardListBioactivitySummaryAsResult(HazardListBioactivitySummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;BioactivitySummaryAssayListListResponse&gt; HazardListBioactivitySummaryAssayList(HazardListBioactivitySummaryAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayBioactivity.HazardListBioactivitySummaryAssayList(
        new HazardListBioactivitySummaryAssayListRequest { Limit = 1000 });
    // TODO: Handle 'response' of type BioactivitySummaryAssayListListResponse
}
catch (ApiException<HazardListBioactivitySummaryAssayListError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayBioactivity.HazardListBioactivitySummaryAssayListAsResult(
    new HazardListBioactivitySummaryAssayListRequest { Limit = 1000 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type BioactivitySummaryAssayListListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListBioactivitySummaryAssayListRequest](src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardListBioactivitySummaryAssayListRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[BioactivitySummaryAssayListListResponse](src/ChemicalInsightsApi/Models/BioactivitySummaryAssayListListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListBioactivitySummaryAssayListError](src/ChemicalInsightsApi/Errors/HazardListBioactivitySummaryAssayListError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;BioactivitySummaryAssayListListResponse, HazardListBioactivitySummaryAssayListError&gt;&gt; HazardListBioactivitySummaryAssayListAsResult(HazardListBioactivitySummaryAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;MinimumBioactivityListResponse&gt; HazardListMinimumBioactivity(HazardListMinimumBioactivityRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayBioactivity.HazardListMinimumBioactivity(
        new HazardListMinimumBioactivityRequest { Limit = 1000 });
    // TODO: Handle 'response' of type MinimumBioactivityListResponse
}
catch (ApiException<HazardListMinimumBioactivityError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayBioactivity.HazardListMinimumBioactivityAsResult(
    new HazardListMinimumBioactivityRequest { Limit = 1000 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type MinimumBioactivityListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListMinimumBioactivityRequest](src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardListMinimumBioactivityRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[MinimumBioactivityListResponse](src/ChemicalInsightsApi/Models/MinimumBioactivityListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListMinimumBioactivityError](src/ChemicalInsightsApi/Errors/HazardListMinimumBioactivityError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;MinimumBioactivityListResponse, HazardListMinimumBioactivityError&gt;&gt; HazardListMinimumBioactivityAsResult(HazardListMinimumBioactivityRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;BioactivityAssayListProjectionResponse&gt; HazardSearchBioactivityAssayListByCichemId(HazardSearchBioactivityAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemId(
        new HazardSearchBioactivityAssayListByCichemIdRequest
        {
            CichemId = "CICHEM000201822",
            Projection = BioactivityAssayListProjection.CipherPotencyAssayList,
        });
    // TODO: Handle 'response' of type BioactivityAssayListProjectionResponse
}
catch (ApiException<HazardSearchBioactivityAssayListByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdAsResult(
    new HazardSearchBioactivityAssayListByCichemIdRequest
    {
        CichemId = "CICHEM000201822",
        Projection = BioactivityAssayListProjection.CipherPotencyAssayList,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type BioactivityAssayListProjectionResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchBioactivityAssayListByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardSearchBioactivityAssayListByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[BioactivityAssayListProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/BioactivityAssayListProjectionResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchBioactivityAssayListByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchBioactivityAssayListByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;BioactivityAssayListProjectionResponse, HazardSearchBioactivityAssayListByCichemIdError&gt;&gt; HazardSearchBioactivityAssayListByCichemIdAsResult(HazardSearchBioactivityAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;BioactivitySearchResponse&gt; HazardSearchBioactivityByAeid(HazardSearchBioactivityByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayBioactivity.HazardSearchBioactivityByAeid(
        new HazardSearchBioactivityByAeidRequest { Aeid = 2112L });
    // TODO: Handle 'response' of type BioactivitySearchResponse
}
catch (ApiException<HazardSearchBioactivityByAeidError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayBioactivity.HazardSearchBioactivityByAeidAsResult(
    new HazardSearchBioactivityByAeidRequest { Aeid = 2112L });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type BioactivitySearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchBioactivityByAeidRequest](src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardSearchBioactivityByAeidRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[BioactivitySearchResponse](src/ChemicalInsightsApi/Models/BioactivitySearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchBioactivityByAeidError](src/ChemicalInsightsApi/Errors/HazardSearchBioactivityByAeidError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;BioactivitySearchResponse, HazardSearchBioactivityByAeidError&gt;&gt; HazardSearchBioactivityByAeidAsResult(HazardSearchBioactivityByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;BioactivityProjectionResponse&gt; HazardSearchBioactivityByCichemId(HazardSearchBioactivityByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayBioactivity.HazardSearchBioactivityByCichemId(
        new HazardSearchBioactivityByCichemIdRequest
        {
            CichemId = "CICHEM000201822",
            Projection = BioactivityProjection.CipherPotencyDetails,
        });
    // TODO: Handle 'response' of type BioactivityProjectionResponse
}
catch (ApiException<HazardSearchBioactivityByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayBioactivity.HazardSearchBioactivityByCichemIdAsResult(
    new HazardSearchBioactivityByCichemIdRequest
    {
        CichemId = "CICHEM000201822",
        Projection = BioactivityProjection.CipherPotencyDetails,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type BioactivityProjectionResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchBioactivityByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardSearchBioactivityByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[BioactivityProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/BioactivityProjectionResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchBioactivityByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchBioactivityByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;BioactivityProjectionResponse, HazardSearchBioactivityByCichemIdError&gt;&gt; HazardSearchBioactivityByCichemIdAsResult(HazardSearchBioactivityByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;BioactivitySummaryAssayListProjectionResponse&gt; HazardSearchBioactivitySummaryAssayListByCichemId(HazardSearchBioactivitySummaryAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemId(
        new HazardSearchBioactivitySummaryAssayListByCichemIdRequest
        {
            CichemId = "CICHEM000201822",
            Projection = BioactivitySummaryAssayListProjection.CipherLstCovHisto,
        });
    // TODO: Handle 'response' of type BioactivitySummaryAssayListProjectionResponse
}
catch (ApiException<HazardSearchBioactivitySummaryAssayListByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdAsResult(
    new HazardSearchBioactivitySummaryAssayListByCichemIdRequest
    {
        CichemId = "CICHEM000201822",
        Projection = BioactivitySummaryAssayListProjection.CipherLstCovHisto,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type BioactivitySummaryAssayListProjectionResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchBioactivitySummaryAssayListByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardSearchBioactivitySummaryAssayListByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[BioactivitySummaryAssayListProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/BioactivitySummaryAssayListProjectionResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchBioactivitySummaryAssayListByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchBioactivitySummaryAssayListByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;BioactivitySummaryAssayListProjectionResponse, HazardSearchBioactivitySummaryAssayListByCichemIdError&gt;&gt; HazardSearchBioactivitySummaryAssayListByCichemIdAsResult(HazardSearchBioactivitySummaryAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;BioactivitySummaryProjectionResponse&gt; HazardSearchBioactivitySummaryByCichemId(HazardSearchBioactivitySummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemId(
        new HazardSearchBioactivitySummaryByCichemIdRequest
        {
            CichemId = "CICHEM000201822",
            Projection = BioactivitySummaryProjection.CipherTaExecSum,
        });
    // TODO: Handle 'response' of type BioactivitySummaryProjectionResponse
}
catch (ApiException<HazardSearchBioactivitySummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdAsResult(
    new HazardSearchBioactivitySummaryByCichemIdRequest
    {
        CichemId = "CICHEM000201822",
        Projection = BioactivitySummaryProjection.CipherTaExecSum,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type BioactivitySummaryProjectionResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchBioactivitySummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardSearchBioactivitySummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[BioactivitySummaryProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/BioactivitySummaryProjectionResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchBioactivitySummaryByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchBioactivitySummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;BioactivitySummaryProjectionResponse, HazardSearchBioactivitySummaryByCichemIdError&gt;&gt; HazardSearchBioactivitySummaryByCichemIdAsResult(HazardSearchBioactivitySummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;MinimumBioactivitySearchResponse&gt; HazardSearchMinimumBioactivityByCichemId(HazardSearchMinimumBioactivityByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemId(
        new HazardSearchMinimumBioactivityByCichemIdRequest { CichemId = "CICHEM000201822" });
    // TODO: Handle 'response' of type MinimumBioactivitySearchResponse
}
catch (ApiException<HazardSearchMinimumBioactivityByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdAsResult(
    new HazardSearchMinimumBioactivityByCichemIdRequest { CichemId = "CICHEM000201822" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type MinimumBioactivitySearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchMinimumBioactivityByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardSearchMinimumBioactivityByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[MinimumBioactivitySearchResponse](src/ChemicalInsightsApi/Models/MinimumBioactivitySearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchMinimumBioactivityByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchMinimumBioactivityByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;MinimumBioactivitySearchResponse, HazardSearchMinimumBioactivityByCichemIdError&gt;&gt; HazardSearchMinimumBioactivityByCichemIdAsResult(HazardSearchMinimumBioactivityByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssayMc

> Source: [HazardAssayMc](src/ChemicalInsightsApi/Api/HazardAssayMc.cs)

<details>
<summary><code>Task&lt;McAllDataListResponse&gt; HazardListMcAllData(HazardListMcAllDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayMc.HazardListMcAllData(new HazardListMcAllDataRequest { Limit = 1000 });
    // TODO: Handle 'response' of type McAllDataListResponse
}
catch (ApiException<HazardListMcAllDataError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayMc.HazardListMcAllDataAsResult(new HazardListMcAllDataRequest { Limit = 1000 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type McAllDataListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListMcAllDataRequest](src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardListMcAllDataRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[McAllDataListResponse](src/ChemicalInsightsApi/Models/McAllDataListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListMcAllDataError](src/ChemicalInsightsApi/Errors/HazardListMcAllDataError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;McAllDataListResponse, HazardListMcAllDataError&gt;&gt; HazardListMcAllDataAsResult(HazardListMcAllDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;McRepresentativeSampleListResponse&gt; HazardListMcRepresentativeSample(HazardListMcRepresentativeSampleRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayMc.HazardListMcRepresentativeSample(
        new HazardListMcRepresentativeSampleRequest { Limit = 1000 });
    // TODO: Handle 'response' of type McRepresentativeSampleListResponse
}
catch (ApiException<HazardListMcRepresentativeSampleError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayMc.HazardListMcRepresentativeSampleAsResult(
    new HazardListMcRepresentativeSampleRequest { Limit = 1000 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type McRepresentativeSampleListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListMcRepresentativeSampleRequest](src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardListMcRepresentativeSampleRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[McRepresentativeSampleListResponse](src/ChemicalInsightsApi/Models/McRepresentativeSampleListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListMcRepresentativeSampleError](src/ChemicalInsightsApi/Errors/HazardListMcRepresentativeSampleError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;McRepresentativeSampleListResponse, HazardListMcRepresentativeSampleError&gt;&gt; HazardListMcRepresentativeSampleAsResult(HazardListMcRepresentativeSampleRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;McSummaryProjectionResponse&gt; HazardListMcSummary(HazardListMcSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayMc.HazardListMcSummary(new HazardListMcSummaryRequest
    {
        Projection = McSummaryProjection.CipherMcSumMedAc50,
        Limit = 1000,
    });
    // TODO: Handle 'response' of type McSummaryProjectionResponse
}
catch (ApiException<HazardListMcSummaryError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayMc.HazardListMcSummaryAsResult(new HazardListMcSummaryRequest
{
    Projection = McSummaryProjection.CipherMcSumMedAc50,
    Limit = 1000,
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type McSummaryProjectionResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListMcSummaryRequest](src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardListMcSummaryRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[McSummaryProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/McSummaryProjectionResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListMcSummaryError](src/ChemicalInsightsApi/Errors/HazardListMcSummaryError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;McSummaryProjectionResponse, HazardListMcSummaryError&gt;&gt; HazardListMcSummaryAsResult(HazardListMcSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;McSummaryAssayListListResponse&gt; HazardListMcSummaryAssayList(HazardListMcSummaryAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayMc.HazardListMcSummaryAssayList(new HazardListMcSummaryAssayListRequest
    {
        Limit = 1000,
    });
    // TODO: Handle 'response' of type McSummaryAssayListListResponse
}
catch (ApiException<HazardListMcSummaryAssayListError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayMc.HazardListMcSummaryAssayListAsResult(new HazardListMcSummaryAssayListRequest
{
    Limit = 1000,
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type McSummaryAssayListListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListMcSummaryAssayListRequest](src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardListMcSummaryAssayListRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[McSummaryAssayListListResponse](src/ChemicalInsightsApi/Models/McSummaryAssayListListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListMcSummaryAssayListError](src/ChemicalInsightsApi/Errors/HazardListMcSummaryAssayListError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;McSummaryAssayListListResponse, HazardListMcSummaryAssayListError&gt;&gt; HazardListMcSummaryAssayListAsResult(HazardListMcSummaryAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;McAllDataSearchResponse&gt; HazardSearchMcAllDataByAeid(HazardSearchMcAllDataByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayMc.HazardSearchMcAllDataByAeid(new HazardSearchMcAllDataByAeidRequest
    {
        Aeid = 1378L,
    });
    // TODO: Handle 'response' of type McAllDataSearchResponse
}
catch (ApiException<HazardSearchMcAllDataByAeidError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayMc.HazardSearchMcAllDataByAeidAsResult(new HazardSearchMcAllDataByAeidRequest
{
    Aeid = 1378L,
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type McAllDataSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchMcAllDataByAeidRequest](src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcAllDataByAeidRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[McAllDataSearchResponse](src/ChemicalInsightsApi/Models/McAllDataSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchMcAllDataByAeidError](src/ChemicalInsightsApi/Errors/HazardSearchMcAllDataByAeidError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;McAllDataSearchResponse, HazardSearchMcAllDataByAeidError&gt;&gt; HazardSearchMcAllDataByAeidAsResult(HazardSearchMcAllDataByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;McAllDataSearchResponse&gt; HazardSearchMcAllDataByCichemId(HazardSearchMcAllDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayMc.HazardSearchMcAllDataByCichemId(new HazardSearchMcAllDataByCichemIdRequest
    {
        CichemId = "CICHEM000201822",
    });
    // TODO: Handle 'response' of type McAllDataSearchResponse
}
catch (ApiException<HazardSearchMcAllDataByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayMc.HazardSearchMcAllDataByCichemIdAsResult(
    new HazardSearchMcAllDataByCichemIdRequest { CichemId = "CICHEM000201822" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type McAllDataSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchMcAllDataByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcAllDataByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[McAllDataSearchResponse](src/ChemicalInsightsApi/Models/McAllDataSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchMcAllDataByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchMcAllDataByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;McAllDataSearchResponse, HazardSearchMcAllDataByCichemIdError&gt;&gt; HazardSearchMcAllDataByCichemIdAsResult(HazardSearchMcAllDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;McRepresentativeSampleSearchResponse&gt; HazardSearchMcRepresentativeSampleByAeid(HazardSearchMcRepresentativeSampleByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayMc.HazardSearchMcRepresentativeSampleByAeid(
        new HazardSearchMcRepresentativeSampleByAeidRequest { Aeid = 1378L });
    // TODO: Handle 'response' of type McRepresentativeSampleSearchResponse
}
catch (ApiException<HazardSearchMcRepresentativeSampleByAeidError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidAsResult(
    new HazardSearchMcRepresentativeSampleByAeidRequest { Aeid = 1378L });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type McRepresentativeSampleSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchMcRepresentativeSampleByAeidRequest](src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcRepresentativeSampleByAeidRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[McRepresentativeSampleSearchResponse](src/ChemicalInsightsApi/Models/McRepresentativeSampleSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchMcRepresentativeSampleByAeidError](src/ChemicalInsightsApi/Errors/HazardSearchMcRepresentativeSampleByAeidError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;McRepresentativeSampleSearchResponse, HazardSearchMcRepresentativeSampleByAeidError&gt;&gt; HazardSearchMcRepresentativeSampleByAeidAsResult(HazardSearchMcRepresentativeSampleByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;McRepresentativeSampleProjectionResponse&gt; HazardSearchMcRepresentativeSampleByCichemId(HazardSearchMcRepresentativeSampleByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemId(
        new HazardSearchMcRepresentativeSampleByCichemIdRequest
        {
            CichemId = "CICHEM000201822",
            Projection = McRepresentativeSampleProjection.Detail,
        });
    // TODO: Handle 'response' of type McRepresentativeSampleProjectionResponse
}
catch (ApiException<HazardSearchMcRepresentativeSampleByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdAsResult(
    new HazardSearchMcRepresentativeSampleByCichemIdRequest
    {
        CichemId = "CICHEM000201822",
        Projection = McRepresentativeSampleProjection.Detail,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type McRepresentativeSampleProjectionResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchMcRepresentativeSampleByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcRepresentativeSampleByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[McRepresentativeSampleProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/McRepresentativeSampleProjectionResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchMcRepresentativeSampleByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchMcRepresentativeSampleByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;McRepresentativeSampleProjectionResponse, HazardSearchMcRepresentativeSampleByCichemIdError&gt;&gt; HazardSearchMcRepresentativeSampleByCichemIdAsResult(HazardSearchMcRepresentativeSampleByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;McSummaryAssayListSearchResponse&gt; HazardSearchMcSummaryAssayListByCichemId(HazardSearchMcSummaryAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayMc.HazardSearchMcSummaryAssayListByCichemId(
        new HazardSearchMcSummaryAssayListByCichemIdRequest { CichemId = "CICHEM000201822" });
    // TODO: Handle 'response' of type McSummaryAssayListSearchResponse
}
catch (ApiException<HazardSearchMcSummaryAssayListByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdAsResult(
    new HazardSearchMcSummaryAssayListByCichemIdRequest { CichemId = "CICHEM000201822" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type McSummaryAssayListSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchMcSummaryAssayListByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcSummaryAssayListByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[McSummaryAssayListSearchResponse](src/ChemicalInsightsApi/Models/McSummaryAssayListSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchMcSummaryAssayListByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchMcSummaryAssayListByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByCichemIdError&gt;&gt; HazardSearchMcSummaryAssayListByCichemIdAsResult(HazardSearchMcSummaryAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;McSummaryAssayListSearchResponse&gt; HazardSearchMcSummaryAssayListById(HazardSearchMcSummaryAssayListByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayMc.HazardSearchMcSummaryAssayListById(
        new HazardSearchMcSummaryAssayListByIdRequest { AssayListId = 158 });
    // TODO: Handle 'response' of type McSummaryAssayListSearchResponse
}
catch (ApiException<HazardSearchMcSummaryAssayListByIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayMc.HazardSearchMcSummaryAssayListByIdAsResult(
    new HazardSearchMcSummaryAssayListByIdRequest { AssayListId = 158 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type McSummaryAssayListSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchMcSummaryAssayListByIdRequest](src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcSummaryAssayListByIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[McSummaryAssayListSearchResponse](src/ChemicalInsightsApi/Models/McSummaryAssayListSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchMcSummaryAssayListByIdError](src/ChemicalInsightsApi/Errors/HazardSearchMcSummaryAssayListByIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByIdError&gt;&gt; HazardSearchMcSummaryAssayListByIdAsResult(HazardSearchMcSummaryAssayListByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;McSummaryAssayListSearchResponse&gt; HazardSearchMcSummaryAssayListByName(HazardSearchMcSummaryAssayListByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayMc.HazardSearchMcSummaryAssayListByName(
        new HazardSearchMcSummaryAssayListByNameRequest { AssayListName = "Cardiotoxicity" });
    // TODO: Handle 'response' of type McSummaryAssayListSearchResponse
}
catch (ApiException<HazardSearchMcSummaryAssayListByNameError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayMc.HazardSearchMcSummaryAssayListByNameAsResult(
    new HazardSearchMcSummaryAssayListByNameRequest { AssayListName = "Cardiotoxicity" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type McSummaryAssayListSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchMcSummaryAssayListByNameRequest](src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcSummaryAssayListByNameRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[McSummaryAssayListSearchResponse](src/ChemicalInsightsApi/Models/McSummaryAssayListSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchMcSummaryAssayListByNameError](src/ChemicalInsightsApi/Errors/HazardSearchMcSummaryAssayListByNameError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByNameError&gt;&gt; HazardSearchMcSummaryAssayListByNameAsResult(HazardSearchMcSummaryAssayListByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;McSummarySearchResponse&gt; HazardSearchMcSummaryByCichemId(HazardSearchMcSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssayMc.HazardSearchMcSummaryByCichemId(new HazardSearchMcSummaryByCichemIdRequest
    {
        CichemId = "CICHEM000201822",
    });
    // TODO: Handle 'response' of type McSummarySearchResponse
}
catch (ApiException<HazardSearchMcSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssayMc.HazardSearchMcSummaryByCichemIdAsResult(
    new HazardSearchMcSummaryByCichemIdRequest { CichemId = "CICHEM000201822" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type McSummarySearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchMcSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[McSummarySearchResponse](src/ChemicalInsightsApi/Models/McSummarySearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchMcSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchMcSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;McSummarySearchResponse, HazardSearchMcSummaryByCichemIdError&gt;&gt; HazardSearchMcSummaryByCichemIdAsResult(HazardSearchMcSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssaySc

> Source: [HazardAssaySc](src/ChemicalInsightsApi/Api/HazardAssaySc.cs)

<details>
<summary><code>Task&lt;ScAllDataListResponse&gt; HazardListScAllData(HazardListScAllDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssaySc.HazardListScAllData(new HazardListScAllDataRequest { Limit = 1000 });
    // TODO: Handle 'response' of type ScAllDataListResponse
}
catch (ApiException<HazardListScAllDataError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssaySc.HazardListScAllDataAsResult(new HazardListScAllDataRequest { Limit = 1000 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ScAllDataListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListScAllDataRequest](src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardListScAllDataRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ScAllDataListResponse](src/ChemicalInsightsApi/Models/ScAllDataListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListScAllDataError](src/ChemicalInsightsApi/Errors/HazardListScAllDataError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ScAllDataListResponse, HazardListScAllDataError&gt;&gt; HazardListScAllDataAsResult(HazardListScAllDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ScRepresentativeSampleListResponse&gt; HazardListScRepresentativeSample(HazardListScRepresentativeSampleRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssaySc.HazardListScRepresentativeSample(
        new HazardListScRepresentativeSampleRequest { Limit = 1000 });
    // TODO: Handle 'response' of type ScRepresentativeSampleListResponse
}
catch (ApiException<HazardListScRepresentativeSampleError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssaySc.HazardListScRepresentativeSampleAsResult(
    new HazardListScRepresentativeSampleRequest { Limit = 1000 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ScRepresentativeSampleListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListScRepresentativeSampleRequest](src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardListScRepresentativeSampleRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ScRepresentativeSampleListResponse](src/ChemicalInsightsApi/Models/ScRepresentativeSampleListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListScRepresentativeSampleError](src/ChemicalInsightsApi/Errors/HazardListScRepresentativeSampleError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ScRepresentativeSampleListResponse, HazardListScRepresentativeSampleError&gt;&gt; HazardListScRepresentativeSampleAsResult(HazardListScRepresentativeSampleRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ScSummaryListResponse&gt; HazardListScSummary(HazardListScSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssaySc.HazardListScSummary(new HazardListScSummaryRequest { Limit = 1000 });
    // TODO: Handle 'response' of type ScSummaryListResponse
}
catch (ApiException<HazardListScSummaryError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssaySc.HazardListScSummaryAsResult(new HazardListScSummaryRequest { Limit = 1000 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ScSummaryListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListScSummaryRequest](src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardListScSummaryRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ScSummaryListResponse](src/ChemicalInsightsApi/Models/ScSummaryListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListScSummaryError](src/ChemicalInsightsApi/Errors/HazardListScSummaryError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ScSummaryListResponse, HazardListScSummaryError&gt;&gt; HazardListScSummaryAsResult(HazardListScSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ScSummaryAssayListListResponse&gt; HazardListScSummaryAssayList(HazardListScSummaryAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssaySc.HazardListScSummaryAssayList(new HazardListScSummaryAssayListRequest
    {
        Limit = 1000,
    });
    // TODO: Handle 'response' of type ScSummaryAssayListListResponse
}
catch (ApiException<HazardListScSummaryAssayListError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssaySc.HazardListScSummaryAssayListAsResult(new HazardListScSummaryAssayListRequest
{
    Limit = 1000,
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ScSummaryAssayListListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListScSummaryAssayListRequest](src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardListScSummaryAssayListRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ScSummaryAssayListListResponse](src/ChemicalInsightsApi/Models/ScSummaryAssayListListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListScSummaryAssayListError](src/ChemicalInsightsApi/Errors/HazardListScSummaryAssayListError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ScSummaryAssayListListResponse, HazardListScSummaryAssayListError&gt;&gt; HazardListScSummaryAssayListAsResult(HazardListScSummaryAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ScAllDataSearchResponse&gt; HazardSearchScAllDataByAeid(HazardSearchScAllDataByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssaySc.HazardSearchScAllDataByAeid(new HazardSearchScAllDataByAeidRequest
    {
        Aeid = 69L,
    });
    // TODO: Handle 'response' of type ScAllDataSearchResponse
}
catch (ApiException<HazardSearchScAllDataByAeidError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssaySc.HazardSearchScAllDataByAeidAsResult(new HazardSearchScAllDataByAeidRequest
{
    Aeid = 69L,
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ScAllDataSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchScAllDataByAeidRequest](src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScAllDataByAeidRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ScAllDataSearchResponse](src/ChemicalInsightsApi/Models/ScAllDataSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchScAllDataByAeidError](src/ChemicalInsightsApi/Errors/HazardSearchScAllDataByAeidError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ScAllDataSearchResponse, HazardSearchScAllDataByAeidError&gt;&gt; HazardSearchScAllDataByAeidAsResult(HazardSearchScAllDataByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ScAllDataSearchResponse&gt; HazardSearchScAllDataByCichemId(HazardSearchScAllDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssaySc.HazardSearchScAllDataByCichemId(new HazardSearchScAllDataByCichemIdRequest
    {
        CichemId = "CICHEM000201822",
    });
    // TODO: Handle 'response' of type ScAllDataSearchResponse
}
catch (ApiException<HazardSearchScAllDataByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssaySc.HazardSearchScAllDataByCichemIdAsResult(
    new HazardSearchScAllDataByCichemIdRequest { CichemId = "CICHEM000201822" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ScAllDataSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchScAllDataByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScAllDataByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ScAllDataSearchResponse](src/ChemicalInsightsApi/Models/ScAllDataSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchScAllDataByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchScAllDataByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ScAllDataSearchResponse, HazardSearchScAllDataByCichemIdError&gt;&gt; HazardSearchScAllDataByCichemIdAsResult(HazardSearchScAllDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ScRepresentativeSampleSearchResponse&gt; HazardSearchScRepresentativeSampleByAeid(HazardSearchScRepresentativeSampleByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssaySc.HazardSearchScRepresentativeSampleByAeid(
        new HazardSearchScRepresentativeSampleByAeidRequest { Aeid = 63L });
    // TODO: Handle 'response' of type ScRepresentativeSampleSearchResponse
}
catch (ApiException<HazardSearchScRepresentativeSampleByAeidError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssaySc.HazardSearchScRepresentativeSampleByAeidAsResult(
    new HazardSearchScRepresentativeSampleByAeidRequest { Aeid = 63L });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ScRepresentativeSampleSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchScRepresentativeSampleByAeidRequest](src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScRepresentativeSampleByAeidRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ScRepresentativeSampleSearchResponse](src/ChemicalInsightsApi/Models/ScRepresentativeSampleSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchScRepresentativeSampleByAeidError](src/ChemicalInsightsApi/Errors/HazardSearchScRepresentativeSampleByAeidError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByAeidError&gt;&gt; HazardSearchScRepresentativeSampleByAeidAsResult(HazardSearchScRepresentativeSampleByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ScRepresentativeSampleSearchResponse&gt; HazardSearchScRepresentativeSampleByCichemId(HazardSearchScRepresentativeSampleByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssaySc.HazardSearchScRepresentativeSampleByCichemId(
        new HazardSearchScRepresentativeSampleByCichemIdRequest { CichemId = "CICHEM000201822" });
    // TODO: Handle 'response' of type ScRepresentativeSampleSearchResponse
}
catch (ApiException<HazardSearchScRepresentativeSampleByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdAsResult(
    new HazardSearchScRepresentativeSampleByCichemIdRequest { CichemId = "CICHEM000201822" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ScRepresentativeSampleSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchScRepresentativeSampleByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScRepresentativeSampleByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ScRepresentativeSampleSearchResponse](src/ChemicalInsightsApi/Models/ScRepresentativeSampleSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchScRepresentativeSampleByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchScRepresentativeSampleByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByCichemIdError&gt;&gt; HazardSearchScRepresentativeSampleByCichemIdAsResult(HazardSearchScRepresentativeSampleByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ScSummaryAssayListSearchResponse&gt; HazardSearchScSummaryAssayListByCichemId(HazardSearchScSummaryAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssaySc.HazardSearchScSummaryAssayListByCichemId(
        new HazardSearchScSummaryAssayListByCichemIdRequest { CichemId = "CICHEM000201822" });
    // TODO: Handle 'response' of type ScSummaryAssayListSearchResponse
}
catch (ApiException<HazardSearchScSummaryAssayListByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdAsResult(
    new HazardSearchScSummaryAssayListByCichemIdRequest { CichemId = "CICHEM000201822" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ScSummaryAssayListSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchScSummaryAssayListByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScSummaryAssayListByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ScSummaryAssayListSearchResponse](src/ChemicalInsightsApi/Models/ScSummaryAssayListSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchScSummaryAssayListByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchScSummaryAssayListByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByCichemIdError&gt;&gt; HazardSearchScSummaryAssayListByCichemIdAsResult(HazardSearchScSummaryAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ScSummaryAssayListSearchResponse&gt; HazardSearchScSummaryAssayListById(HazardSearchScSummaryAssayListByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssaySc.HazardSearchScSummaryAssayListById(
        new HazardSearchScSummaryAssayListByIdRequest { AssayListId = 151 });
    // TODO: Handle 'response' of type ScSummaryAssayListSearchResponse
}
catch (ApiException<HazardSearchScSummaryAssayListByIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssaySc.HazardSearchScSummaryAssayListByIdAsResult(
    new HazardSearchScSummaryAssayListByIdRequest { AssayListId = 151 });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ScSummaryAssayListSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchScSummaryAssayListByIdRequest](src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScSummaryAssayListByIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ScSummaryAssayListSearchResponse](src/ChemicalInsightsApi/Models/ScSummaryAssayListSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchScSummaryAssayListByIdError](src/ChemicalInsightsApi/Errors/HazardSearchScSummaryAssayListByIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByIdError&gt;&gt; HazardSearchScSummaryAssayListByIdAsResult(HazardSearchScSummaryAssayListByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ScSummaryAssayListSearchResponse&gt; HazardSearchScSummaryAssayListByName(HazardSearchScSummaryAssayListByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssaySc.HazardSearchScSummaryAssayListByName(
        new HazardSearchScSummaryAssayListByNameRequest { AssayListName = "ToxCast ER" });
    // TODO: Handle 'response' of type ScSummaryAssayListSearchResponse
}
catch (ApiException<HazardSearchScSummaryAssayListByNameError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssaySc.HazardSearchScSummaryAssayListByNameAsResult(
    new HazardSearchScSummaryAssayListByNameRequest { AssayListName = "ToxCast ER" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ScSummaryAssayListSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchScSummaryAssayListByNameRequest](src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScSummaryAssayListByNameRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ScSummaryAssayListSearchResponse](src/ChemicalInsightsApi/Models/ScSummaryAssayListSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchScSummaryAssayListByNameError](src/ChemicalInsightsApi/Errors/HazardSearchScSummaryAssayListByNameError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByNameError&gt;&gt; HazardSearchScSummaryAssayListByNameAsResult(HazardSearchScSummaryAssayListByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ScSummarySearchResponse&gt; HazardSearchScSummaryByCichemId(HazardSearchScSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssaySc.HazardSearchScSummaryByCichemId(new HazardSearchScSummaryByCichemIdRequest
    {
        CichemId = "CICHEM000201822",
    });
    // TODO: Handle 'response' of type ScSummarySearchResponse
}
catch (ApiException<HazardSearchScSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssaySc.HazardSearchScSummaryByCichemIdAsResult(
    new HazardSearchScSummaryByCichemIdRequest { CichemId = "CICHEM000201822" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ScSummarySearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchScSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ScSummarySearchResponse](src/ChemicalInsightsApi/Models/ScSummarySearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchScSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchScSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ScSummarySearchResponse, HazardSearchScSummaryByCichemIdError&gt;&gt; HazardSearchScSummaryByCichemIdAsResult(HazardSearchScSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## HazardAssessments

> Source: [HazardAssessments](src/ChemicalInsightsApi/Api/HazardAssessments.cs)

<details>
<summary><code>Task&lt;AssessmentProjectionResponse&gt; HazardBatchSearchAssessmentByCichemId(HazardBatchSearchAssessmentByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssessments.HazardBatchSearchAssessmentByCichemId(
        new HazardBatchSearchAssessmentByCichemIdRequest
        {
            Body = new AssessmentBatchByCichemIdRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type AssessmentProjectionResponse
}
catch (ApiException<HazardBatchSearchAssessmentByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssessments.HazardBatchSearchAssessmentByCichemIdAsResult(
    new HazardBatchSearchAssessmentByCichemIdRequest
    {
        Body = new AssessmentBatchByCichemIdRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type AssessmentProjectionResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardBatchSearchAssessmentByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssessments/HazardBatchSearchAssessmentByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[AssessmentProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/AssessmentProjectionResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardBatchSearchAssessmentByCichemIdError](src/ChemicalInsightsApi/Errors/HazardBatchSearchAssessmentByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;AssessmentProjectionResponse, HazardBatchSearchAssessmentByCichemIdError&gt;&gt; HazardBatchSearchAssessmentByCichemIdAsResult(HazardBatchSearchAssessmentByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CarcinogenicClassificationSearchResponse&gt; HazardBatchSearchCarcinogenicClassificationByCichemId(HazardBatchSearchCarcinogenicClassificationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemId(
        new HazardBatchSearchCarcinogenicClassificationByCichemIdRequest
        {
            Body = new CarcinogenicClassificationBatchByCichemIdRequest
            {
                CichemIds = ["CICHEM000206011", "CICHEM000204495"],
            },
        });
    // TODO: Handle 'response' of type CarcinogenicClassificationSearchResponse
}
catch (ApiException<HazardBatchSearchCarcinogenicClassificationByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdAsResult(
    new HazardBatchSearchCarcinogenicClassificationByCichemIdRequest
    {
        Body = new CarcinogenicClassificationBatchByCichemIdRequest
        {
            CichemIds = ["CICHEM000206011", "CICHEM000204495"],
        },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CarcinogenicClassificationSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardBatchSearchCarcinogenicClassificationByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssessments/HazardBatchSearchCarcinogenicClassificationByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CarcinogenicClassificationSearchResponse](src/ChemicalInsightsApi/Models/CarcinogenicClassificationSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardBatchSearchCarcinogenicClassificationByCichemIdError](src/ChemicalInsightsApi/Errors/HazardBatchSearchCarcinogenicClassificationByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CarcinogenicClassificationSearchResponse, HazardBatchSearchCarcinogenicClassificationByCichemIdError&gt;&gt; HazardBatchSearchCarcinogenicClassificationByCichemIdAsResult(HazardBatchSearchCarcinogenicClassificationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;AssessmentListResponse&gt; HazardListAssessment(HazardListAssessmentRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssessments.HazardListAssessment(new HazardListAssessmentRequest());
    // TODO: Handle 'response' of type AssessmentListResponse
}
catch (ApiException<HazardListAssessmentError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssessments.HazardListAssessmentAsResult(new HazardListAssessmentRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type AssessmentListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListAssessmentRequest](src/ChemicalInsightsApi/Requests/HazardAssessments/HazardListAssessmentRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[AssessmentListResponse](src/ChemicalInsightsApi/Models/AssessmentListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListAssessmentError](src/ChemicalInsightsApi/Errors/HazardListAssessmentError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;AssessmentListResponse, HazardListAssessmentError&gt;&gt; HazardListAssessmentAsResult(HazardListAssessmentRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CarcinogenicClassificationListResponse&gt; HazardListCarcinogenicClassification(HazardListCarcinogenicClassificationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssessments.HazardListCarcinogenicClassification(
        new HazardListCarcinogenicClassificationRequest());
    // TODO: Handle 'response' of type CarcinogenicClassificationListResponse
}
catch (ApiException<HazardListCarcinogenicClassificationError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssessments.HazardListCarcinogenicClassificationAsResult(
    new HazardListCarcinogenicClassificationRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CarcinogenicClassificationListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListCarcinogenicClassificationRequest](src/ChemicalInsightsApi/Requests/HazardAssessments/HazardListCarcinogenicClassificationRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CarcinogenicClassificationListResponse](src/ChemicalInsightsApi/Models/CarcinogenicClassificationListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListCarcinogenicClassificationError](src/ChemicalInsightsApi/Errors/HazardListCarcinogenicClassificationError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CarcinogenicClassificationListResponse, HazardListCarcinogenicClassificationError&gt;&gt; HazardListCarcinogenicClassificationAsResult(HazardListCarcinogenicClassificationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;AssessmentProjectionResponse&gt; HazardSearchAssessmentByCichemId(HazardSearchAssessmentByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssessments.HazardSearchAssessmentByCichemId(
        new HazardSearchAssessmentByCichemIdRequest { CichemId = "CICHEM000242008" });
    // TODO: Handle 'response' of type AssessmentProjectionResponse
}
catch (ApiException<HazardSearchAssessmentByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssessments.HazardSearchAssessmentByCichemIdAsResult(
    new HazardSearchAssessmentByCichemIdRequest { CichemId = "CICHEM000242008" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type AssessmentProjectionResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchAssessmentByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssessments/HazardSearchAssessmentByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[AssessmentProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/AssessmentProjectionResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchAssessmentByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchAssessmentByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;AssessmentProjectionResponse, HazardSearchAssessmentByCichemIdError&gt;&gt; HazardSearchAssessmentByCichemIdAsResult(HazardSearchAssessmentByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;CarcinogenicClassificationSearchResponse&gt; HazardSearchCarcinogenicClassificationByCichemId(HazardSearchCarcinogenicClassificationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardAssessments.HazardSearchCarcinogenicClassificationByCichemId(
        new HazardSearchCarcinogenicClassificationByCichemIdRequest { CichemId = "CICHEM000215970" });
    // TODO: Handle 'response' of type CarcinogenicClassificationSearchResponse
}
catch (ApiException<HazardSearchCarcinogenicClassificationByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdAsResult(
    new HazardSearchCarcinogenicClassificationByCichemIdRequest { CichemId = "CICHEM000215970" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type CarcinogenicClassificationSearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchCarcinogenicClassificationByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardAssessments/HazardSearchCarcinogenicClassificationByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[CarcinogenicClassificationSearchResponse](src/ChemicalInsightsApi/Models/CarcinogenicClassificationSearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchCarcinogenicClassificationByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchCarcinogenicClassificationByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;CarcinogenicClassificationSearchResponse, HazardSearchCarcinogenicClassificationByCichemIdError&gt;&gt; HazardSearchCarcinogenicClassificationByCichemIdAsResult(HazardSearchCarcinogenicClassificationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## HazardHtpp

> Source: [HazardHtpp](src/ChemicalInsightsApi/Api/HazardHtpp.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HtppCategoryResponse&gt;&gt; HazardBatchSearchHtppCategoryByCichemId(HazardBatchSearchHtppCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHtpp.HazardBatchSearchHtppCategoryByCichemId(
        new HazardBatchSearchHtppCategoryByCichemIdRequest
        {
            Body = new HtppCategoryBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<HtppCategoryResponse>
}
catch (ApiException<HazardBatchSearchHtppCategoryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdAsResult(
    new HazardBatchSearchHtppCategoryByCichemIdRequest
    {
        Body = new HtppCategoryBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HtppCategoryResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardBatchSearchHtppCategoryByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardHtpp/HazardBatchSearchHtppCategoryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HtppCategoryResponse](src/ChemicalInsightsApi/Models/HtppCategoryResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardBatchSearchHtppCategoryByCichemIdError](src/ChemicalInsightsApi/Errors/HazardBatchSearchHtppCategoryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HtppCategoryResponse&gt;, HazardBatchSearchHtppCategoryByCichemIdError&gt;&gt; HazardBatchSearchHtppCategoryByCichemIdAsResult(HazardBatchSearchHtppCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HtppFeatureProjectionResponse&gt;&gt; HazardBatchSearchHtppFeatureByCichemId(HazardBatchSearchHtppFeatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHtpp.HazardBatchSearchHtppFeatureByCichemId(
        new HazardBatchSearchHtppFeatureByCichemIdRequest
        {
            Projection = HtppFeatureProjection.Detail,
            Body = new HtppFeatureBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<HtppFeatureProjectionResponse>
}
catch (ApiException<HazardBatchSearchHtppFeatureByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdAsResult(
    new HazardBatchSearchHtppFeatureByCichemIdRequest
    {
        Projection = HtppFeatureProjection.Detail,
        Body = new HtppFeatureBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HtppFeatureProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardBatchSearchHtppFeatureByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardHtpp/HazardBatchSearchHtppFeatureByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HtppFeatureProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/HtppFeatureProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardBatchSearchHtppFeatureByCichemIdError](src/ChemicalInsightsApi/Errors/HazardBatchSearchHtppFeatureByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HtppFeatureProjectionResponse&gt;, HazardBatchSearchHtppFeatureByCichemIdError&gt;&gt; HazardBatchSearchHtppFeatureByCichemIdAsResult(HazardBatchSearchHtppFeatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HtppPodProjectionResponse&gt;&gt; HazardBatchSearchHtppPodByCichemId(HazardBatchSearchHtppPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHtpp.HazardBatchSearchHtppPodByCichemId(
        new HazardBatchSearchHtppPodByCichemIdRequest
        {
            Projection = HtppPodProjection.Detail,
            Body = new HtppPodBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<HtppPodProjectionResponse>
}
catch (ApiException<HazardBatchSearchHtppPodByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHtpp.HazardBatchSearchHtppPodByCichemIdAsResult(
    new HazardBatchSearchHtppPodByCichemIdRequest
    {
        Projection = HtppPodProjection.Detail,
        Body = new HtppPodBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HtppPodProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardBatchSearchHtppPodByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardHtpp/HazardBatchSearchHtppPodByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HtppPodProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/HtppPodProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardBatchSearchHtppPodByCichemIdError](src/ChemicalInsightsApi/Errors/HazardBatchSearchHtppPodByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HtppPodProjectionResponse&gt;, HazardBatchSearchHtppPodByCichemIdError&gt;&gt; HazardBatchSearchHtppPodByCichemIdAsResult(HazardBatchSearchHtppPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;HtppCategoryListResponse&gt; HazardListHtppCategory(HazardListHtppCategoryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHtpp.HazardListHtppCategory(new HazardListHtppCategoryRequest());
    // TODO: Handle 'response' of type HtppCategoryListResponse
}
catch (ApiException<HazardListHtppCategoryError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHtpp.HazardListHtppCategoryAsResult(new HazardListHtppCategoryRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type HtppCategoryListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListHtppCategoryRequest](src/ChemicalInsightsApi/Requests/HazardHtpp/HazardListHtppCategoryRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[HtppCategoryListResponse](src/ChemicalInsightsApi/Models/HtppCategoryListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListHtppCategoryError](src/ChemicalInsightsApi/Errors/HazardListHtppCategoryError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;HtppCategoryListResponse, HazardListHtppCategoryError&gt;&gt; HazardListHtppCategoryAsResult(HazardListHtppCategoryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;HtppFeatureListResponse&gt; HazardListHtppFeature(HazardListHtppFeatureRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHtpp.HazardListHtppFeature(new HazardListHtppFeatureRequest());
    // TODO: Handle 'response' of type HtppFeatureListResponse
}
catch (ApiException<HazardListHtppFeatureError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHtpp.HazardListHtppFeatureAsResult(new HazardListHtppFeatureRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type HtppFeatureListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListHtppFeatureRequest](src/ChemicalInsightsApi/Requests/HazardHtpp/HazardListHtppFeatureRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[HtppFeatureListResponse](src/ChemicalInsightsApi/Models/HtppFeatureListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListHtppFeatureError](src/ChemicalInsightsApi/Errors/HazardListHtppFeatureError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;HtppFeatureListResponse, HazardListHtppFeatureError&gt;&gt; HazardListHtppFeatureAsResult(HazardListHtppFeatureRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;HtppPodListResponse&gt; HazardListHtppPod(HazardListHtppPodRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHtpp.HazardListHtppPod(new HazardListHtppPodRequest());
    // TODO: Handle 'response' of type HtppPodListResponse
}
catch (ApiException<HazardListHtppPodError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHtpp.HazardListHtppPodAsResult(new HazardListHtppPodRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type HtppPodListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListHtppPodRequest](src/ChemicalInsightsApi/Requests/HazardHtpp/HazardListHtppPodRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[HtppPodListResponse](src/ChemicalInsightsApi/Models/HtppPodListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListHtppPodError](src/ChemicalInsightsApi/Errors/HazardListHtppPodError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;HtppPodListResponse, HazardListHtppPodError&gt;&gt; HazardListHtppPodAsResult(HazardListHtppPodRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HtppCategoryResponse&gt;&gt; HazardSearchHtppCategoryByCichemId(HazardSearchHtppCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHtpp.HazardSearchHtppCategoryByCichemId(
        new HazardSearchHtppCategoryByCichemIdRequest { CichemId = "CICHEM010365120" });
    // TODO: Handle 'response' of type IReadOnlyList<HtppCategoryResponse>
}
catch (ApiException<HazardSearchHtppCategoryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHtpp.HazardSearchHtppCategoryByCichemIdAsResult(
    new HazardSearchHtppCategoryByCichemIdRequest { CichemId = "CICHEM010365120" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HtppCategoryResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchHtppCategoryByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardHtpp/HazardSearchHtppCategoryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HtppCategoryResponse](src/ChemicalInsightsApi/Models/HtppCategoryResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchHtppCategoryByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchHtppCategoryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HtppCategoryResponse&gt;, HazardSearchHtppCategoryByCichemIdError&gt;&gt; HazardSearchHtppCategoryByCichemIdAsResult(HazardSearchHtppCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HtppFeatureProjectionResponse&gt;&gt; HazardSearchHtppFeatureByCichemId(HazardSearchHtppFeatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHtpp.HazardSearchHtppFeatureByCichemId(
        new HazardSearchHtppFeatureByCichemIdRequest { CichemId = "CICHEM010365120" });
    // TODO: Handle 'response' of type IReadOnlyList<HtppFeatureProjectionResponse>
}
catch (ApiException<HazardSearchHtppFeatureByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHtpp.HazardSearchHtppFeatureByCichemIdAsResult(
    new HazardSearchHtppFeatureByCichemIdRequest { CichemId = "CICHEM010365120" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HtppFeatureProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchHtppFeatureByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardHtpp/HazardSearchHtppFeatureByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HtppFeatureProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/HtppFeatureProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchHtppFeatureByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchHtppFeatureByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HtppFeatureProjectionResponse&gt;, HazardSearchHtppFeatureByCichemIdError&gt;&gt; HazardSearchHtppFeatureByCichemIdAsResult(HazardSearchHtppFeatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HtppPodProjectionResponse&gt;&gt; HazardSearchHtppPodByCichemId(HazardSearchHtppPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHtpp.HazardSearchHtppPodByCichemId(new HazardSearchHtppPodByCichemIdRequest
    {
        CichemId = "CICHEM010365120",
    });
    // TODO: Handle 'response' of type IReadOnlyList<HtppPodProjectionResponse>
}
catch (ApiException<HazardSearchHtppPodByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHtpp.HazardSearchHtppPodByCichemIdAsResult(new HazardSearchHtppPodByCichemIdRequest
{
    CichemId = "CICHEM010365120",
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HtppPodProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchHtppPodByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardHtpp/HazardSearchHtppPodByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HtppPodProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/HtppPodProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchHtppPodByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchHtppPodByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HtppPodProjectionResponse&gt;, HazardSearchHtppPodByCichemIdError&gt;&gt; HazardSearchHtppPodByCichemIdAsResult(HazardSearchHtppPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## HazardHttr

> Source: [HazardHttr](src/ChemicalInsightsApi/Api/HazardHttr.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HttrPodProjectionResponse&gt;&gt; HazardBatchSearchHttrPodByCichemId(HazardBatchSearchHttrPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHttr.HazardBatchSearchHttrPodByCichemId(
        new HazardBatchSearchHttrPodByCichemIdRequest
        {
            Projection = HttrPodProjection.Detail,
            Body = new HttrPodBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<HttrPodProjectionResponse>
}
catch (ApiException<HazardBatchSearchHttrPodByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHttr.HazardBatchSearchHttrPodByCichemIdAsResult(
    new HazardBatchSearchHttrPodByCichemIdRequest
    {
        Projection = HttrPodProjection.Detail,
        Body = new HttrPodBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HttrPodProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardBatchSearchHttrPodByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardHttr/HazardBatchSearchHttrPodByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HttrPodProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/HttrPodProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardBatchSearchHttrPodByCichemIdError](src/ChemicalInsightsApi/Errors/HazardBatchSearchHttrPodByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HttrPodProjectionResponse&gt;, HazardBatchSearchHttrPodByCichemIdError&gt;&gt; HazardBatchSearchHttrPodByCichemIdAsResult(HazardBatchSearchHttrPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HttrSignatureProjectionResponse&gt;&gt; HazardBatchSearchHttrSignatureByCichemId(HazardBatchSearchHttrSignatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHttr.HazardBatchSearchHttrSignatureByCichemId(
        new HazardBatchSearchHttrSignatureByCichemIdRequest
        {
            Projection = HttrSignatureProjection.Detail,
            Body = new HttrSignatureBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<HttrSignatureProjectionResponse>
}
catch (ApiException<HazardBatchSearchHttrSignatureByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHttr.HazardBatchSearchHttrSignatureByCichemIdAsResult(
    new HazardBatchSearchHttrSignatureByCichemIdRequest
    {
        Projection = HttrSignatureProjection.Detail,
        Body = new HttrSignatureBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HttrSignatureProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardBatchSearchHttrSignatureByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardHttr/HazardBatchSearchHttrSignatureByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HttrSignatureProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/HttrSignatureProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardBatchSearchHttrSignatureByCichemIdError](src/ChemicalInsightsApi/Errors/HazardBatchSearchHttrSignatureByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HttrSignatureProjectionResponse&gt;, HazardBatchSearchHttrSignatureByCichemIdError&gt;&gt; HazardBatchSearchHttrSignatureByCichemIdAsResult(HazardBatchSearchHttrSignatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;HttrPodListResponse&gt; HazardListHttrPod(HazardListHttrPodRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHttr.HazardListHttrPod(new HazardListHttrPodRequest());
    // TODO: Handle 'response' of type HttrPodListResponse
}
catch (ApiException<HazardListHttrPodError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHttr.HazardListHttrPodAsResult(new HazardListHttrPodRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type HttrPodListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListHttrPodRequest](src/ChemicalInsightsApi/Requests/HazardHttr/HazardListHttrPodRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[HttrPodListResponse](src/ChemicalInsightsApi/Models/HttrPodListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListHttrPodError](src/ChemicalInsightsApi/Errors/HazardListHttrPodError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;HttrPodListResponse, HazardListHttrPodError&gt;&gt; HazardListHttrPodAsResult(HazardListHttrPodRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;HttrSignatureListResponse&gt; HazardListHttrSignature(HazardListHttrSignatureRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHttr.HazardListHttrSignature(new HazardListHttrSignatureRequest());
    // TODO: Handle 'response' of type HttrSignatureListResponse
}
catch (ApiException<HazardListHttrSignatureError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHttr.HazardListHttrSignatureAsResult(new HazardListHttrSignatureRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type HttrSignatureListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListHttrSignatureRequest](src/ChemicalInsightsApi/Requests/HazardHttr/HazardListHttrSignatureRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[HttrSignatureListResponse](src/ChemicalInsightsApi/Models/HttrSignatureListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListHttrSignatureError](src/ChemicalInsightsApi/Errors/HazardListHttrSignatureError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;HttrSignatureListResponse, HazardListHttrSignatureError&gt;&gt; HazardListHttrSignatureAsResult(HazardListHttrSignatureRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HttrPodProjectionResponse&gt;&gt; HazardSearchHttrPodByCichemId(HazardSearchHttrPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHttr.HazardSearchHttrPodByCichemId(new HazardSearchHttrPodByCichemIdRequest
    {
        CichemId = "CICHEM010365120",
    });
    // TODO: Handle 'response' of type IReadOnlyList<HttrPodProjectionResponse>
}
catch (ApiException<HazardSearchHttrPodByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHttr.HazardSearchHttrPodByCichemIdAsResult(new HazardSearchHttrPodByCichemIdRequest
{
    CichemId = "CICHEM010365120",
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HttrPodProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchHttrPodByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardHttr/HazardSearchHttrPodByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HttrPodProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/HttrPodProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchHttrPodByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchHttrPodByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HttrPodProjectionResponse&gt;, HazardSearchHttrPodByCichemIdError&gt;&gt; HazardSearchHttrPodByCichemIdAsResult(HazardSearchHttrPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HttrSignatureProjectionResponse&gt;&gt; HazardSearchHttrSignatureByCichemId(HazardSearchHttrSignatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardHttr.HazardSearchHttrSignatureByCichemId(
        new HazardSearchHttrSignatureByCichemIdRequest { CichemId = "CICHEM010365120" });
    // TODO: Handle 'response' of type IReadOnlyList<HttrSignatureProjectionResponse>
}
catch (ApiException<HazardSearchHttrSignatureByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardHttr.HazardSearchHttrSignatureByCichemIdAsResult(
    new HazardSearchHttrSignatureByCichemIdRequest { CichemId = "CICHEM010365120" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HttrSignatureProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchHttrSignatureByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardHttr/HazardSearchHttrSignatureByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HttrSignatureProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/HttrSignatureProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchHttrSignatureByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchHttrSignatureByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HttrSignatureProjectionResponse&gt;, HazardSearchHttrSignatureByCichemIdError&gt;&gt; HazardSearchHttrSignatureByCichemIdAsResult(HazardSearchHttrSignatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## HazardInVivo

> Source: [HazardInVivo](src/ChemicalInsightsApi/Api/HazardInVivo.cs)

<details>
<summary><code>Task&lt;InVivoSummaryLookupProjectionResponse&gt; HazardBatchSearchInVivoSummaryByCichemId(HazardBatchSearchInVivoSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardInVivo.HazardBatchSearchInVivoSummaryByCichemId(
        new HazardBatchSearchInVivoSummaryByCichemIdRequest
        {
            Projection = InVivoSummaryProjection.Detail,
            Body = new InVivoSummaryBatchByCichemIdRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type InVivoSummaryLookupProjectionResponse
}
catch (ApiException<HazardBatchSearchInVivoSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdAsResult(
    new HazardBatchSearchInVivoSummaryByCichemIdRequest
    {
        Projection = InVivoSummaryProjection.Detail,
        Body = new InVivoSummaryBatchByCichemIdRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type InVivoSummaryLookupProjectionResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardBatchSearchInVivoSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardInVivo/HazardBatchSearchInVivoSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[InVivoSummaryLookupProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/InVivoSummaryLookupProjectionResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardBatchSearchInVivoSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/HazardBatchSearchInVivoSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;InVivoSummaryLookupProjectionResponse, HazardBatchSearchInVivoSummaryByCichemIdError&gt;&gt; HazardBatchSearchInVivoSummaryByCichemIdAsResult(HazardBatchSearchInVivoSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;InVivoSummaryListResponse&gt; HazardListInVivoSummary(HazardListInVivoSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardInVivo.HazardListInVivoSummary(new HazardListInVivoSummaryRequest());
    // TODO: Handle 'response' of type InVivoSummaryListResponse
}
catch (ApiException<HazardListInVivoSummaryError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardInVivo.HazardListInVivoSummaryAsResult(new HazardListInVivoSummaryRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type InVivoSummaryListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListInVivoSummaryRequest](src/ChemicalInsightsApi/Requests/HazardInVivo/HazardListInVivoSummaryRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[InVivoSummaryListResponse](src/ChemicalInsightsApi/Models/InVivoSummaryListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListInVivoSummaryError](src/ChemicalInsightsApi/Errors/HazardListInVivoSummaryError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;InVivoSummaryListResponse, HazardListInVivoSummaryError&gt;&gt; HazardListInVivoSummaryAsResult(HazardListInVivoSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;InVivoSummaryLookupProjectionResponse&gt; HazardSearchInVivoSummaryByCichemId(HazardSearchInVivoSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardInVivo.HazardSearchInVivoSummaryByCichemId(
        new HazardSearchInVivoSummaryByCichemIdRequest { CichemId = "CICHEM000238485" });
    // TODO: Handle 'response' of type InVivoSummaryLookupProjectionResponse
}
catch (ApiException<HazardSearchInVivoSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardInVivo.HazardSearchInVivoSummaryByCichemIdAsResult(
    new HazardSearchInVivoSummaryByCichemIdRequest { CichemId = "CICHEM000238485" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type InVivoSummaryLookupProjectionResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchInVivoSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardInVivo/HazardSearchInVivoSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[InVivoSummaryLookupProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/InVivoSummaryLookupProjectionResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchInVivoSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchInVivoSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;InVivoSummaryLookupProjectionResponse, HazardSearchInVivoSummaryByCichemIdError&gt;&gt; HazardSearchInVivoSummaryByCichemIdAsResult(HazardSearchInVivoSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## HazardModelsSummary

> Source: [HazardModelsSummary](src/ChemicalInsightsApi/Api/HazardModelsSummary.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;ModelsExecSummaryResponse&gt;&gt; HazardSearchModelsExecSummaryByCichemId(HazardSearchModelsExecSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardModelsSummary.HazardSearchModelsExecSummaryByCichemId(
        new HazardSearchModelsExecSummaryByCichemIdRequest { CichemId = "CICHEM000249409" });
    // TODO: Handle 'response' of type IReadOnlyList<ModelsExecSummaryResponse>
}
catch (ApiException<HazardSearchModelsExecSummaryByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdAsResult(
    new HazardSearchModelsExecSummaryByCichemIdRequest { CichemId = "CICHEM000249409" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<ModelsExecSummaryResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchModelsExecSummaryByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardModelsSummary/HazardSearchModelsExecSummaryByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[ModelsExecSummaryResponse](src/ChemicalInsightsApi/Models/ModelsExecSummaryResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchModelsExecSummaryByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchModelsExecSummaryByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;ModelsExecSummaryResponse&gt;, HazardSearchModelsExecSummaryByCichemIdError&gt;&gt; HazardSearchModelsExecSummaryByCichemIdAsResult(HazardSearchModelsExecSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## HazardOpera

> Source: [HazardOpera](src/ChemicalInsightsApi/Api/HazardOpera.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;OperaCatmosEndpointProjectionResponse&gt;&gt; HazardBatchSearchOperaCatmosEndpointByCichemId(HazardBatchSearchOperaCatmosEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemId(
        new HazardBatchSearchOperaCatmosEndpointByCichemIdRequest
        {
            Projection = OperaCatmosEndpointProjection.Detail,
            Body = new OperaCatmosEndpointBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<OperaCatmosEndpointProjectionResponse>
}
catch (ApiException<HazardBatchSearchOperaCatmosEndpointByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdAsResult(
    new HazardBatchSearchOperaCatmosEndpointByCichemIdRequest
    {
        Projection = OperaCatmosEndpointProjection.Detail,
        Body = new OperaCatmosEndpointBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<OperaCatmosEndpointProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardBatchSearchOperaCatmosEndpointByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardOpera/HazardBatchSearchOperaCatmosEndpointByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[OperaCatmosEndpointProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/OperaCatmosEndpointProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardBatchSearchOperaCatmosEndpointByCichemIdError](src/ChemicalInsightsApi/Errors/HazardBatchSearchOperaCatmosEndpointByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;OperaCatmosEndpointProjectionResponse&gt;, HazardBatchSearchOperaCatmosEndpointByCichemIdError&gt;&gt; HazardBatchSearchOperaCatmosEndpointByCichemIdAsResult(HazardBatchSearchOperaCatmosEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;OperaCerappComparaEndpointProjectionResponse&gt;&gt; HazardBatchSearchOperaCerappComparaEndpointByCichemId(HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemId(
        new HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest
        {
            Projection = OperaCerappComparaEndpointProjection.Detail,
            Body = new OperaCerappComparaEndpointBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>
}
catch (ApiException<HazardBatchSearchOperaCerappComparaEndpointByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdAsResult(
    new HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest
    {
        Projection = OperaCerappComparaEndpointProjection.Detail,
        Body = new OperaCerappComparaEndpointBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardOpera/HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[OperaCerappComparaEndpointProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/OperaCerappComparaEndpointProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardBatchSearchOperaCerappComparaEndpointByCichemIdError](src/ChemicalInsightsApi/Errors/HazardBatchSearchOperaCerappComparaEndpointByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;OperaCerappComparaEndpointProjectionResponse&gt;, HazardBatchSearchOperaCerappComparaEndpointByCichemIdError&gt;&gt; HazardBatchSearchOperaCerappComparaEndpointByCichemIdAsResult(HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;OperaCatmosEndpointListResponse&gt; HazardListOperaCatmosEndpoint(HazardListOperaCatmosEndpointRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardOpera.HazardListOperaCatmosEndpoint(new HazardListOperaCatmosEndpointRequest());
    // TODO: Handle 'response' of type OperaCatmosEndpointListResponse
}
catch (ApiException<HazardListOperaCatmosEndpointError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardOpera.HazardListOperaCatmosEndpointAsResult(new HazardListOperaCatmosEndpointRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type OperaCatmosEndpointListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListOperaCatmosEndpointRequest](src/ChemicalInsightsApi/Requests/HazardOpera/HazardListOperaCatmosEndpointRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[OperaCatmosEndpointListResponse](src/ChemicalInsightsApi/Models/OperaCatmosEndpointListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListOperaCatmosEndpointError](src/ChemicalInsightsApi/Errors/HazardListOperaCatmosEndpointError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;OperaCatmosEndpointListResponse, HazardListOperaCatmosEndpointError&gt;&gt; HazardListOperaCatmosEndpointAsResult(HazardListOperaCatmosEndpointRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;OperaCerappComparaEndpointListResponse&gt; HazardListOperaCerappComparaEndpoint(HazardListOperaCerappComparaEndpointRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardOpera.HazardListOperaCerappComparaEndpoint(
        new HazardListOperaCerappComparaEndpointRequest());
    // TODO: Handle 'response' of type OperaCerappComparaEndpointListResponse
}
catch (ApiException<HazardListOperaCerappComparaEndpointError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardOpera.HazardListOperaCerappComparaEndpointAsResult(
    new HazardListOperaCerappComparaEndpointRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type OperaCerappComparaEndpointListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListOperaCerappComparaEndpointRequest](src/ChemicalInsightsApi/Requests/HazardOpera/HazardListOperaCerappComparaEndpointRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[OperaCerappComparaEndpointListResponse](src/ChemicalInsightsApi/Models/OperaCerappComparaEndpointListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListOperaCerappComparaEndpointError](src/ChemicalInsightsApi/Errors/HazardListOperaCerappComparaEndpointError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;OperaCerappComparaEndpointListResponse, HazardListOperaCerappComparaEndpointError&gt;&gt; HazardListOperaCerappComparaEndpointAsResult(HazardListOperaCerappComparaEndpointRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;OperaCatmosEndpointProjectionResponse&gt;&gt; HazardSearchOperaCatmosEndpointByCichemId(HazardSearchOperaCatmosEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardOpera.HazardSearchOperaCatmosEndpointByCichemId(
        new HazardSearchOperaCatmosEndpointByCichemIdRequest
        {
            CichemId = "CICHEM-001",
            Projection = OperaCatmosEndpointProjection.Detail,
        });
    // TODO: Handle 'response' of type IReadOnlyList<OperaCatmosEndpointProjectionResponse>
}
catch (ApiException<HazardSearchOperaCatmosEndpointByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdAsResult(
    new HazardSearchOperaCatmosEndpointByCichemIdRequest
    {
        CichemId = "CICHEM-001",
        Projection = OperaCatmosEndpointProjection.Detail,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<OperaCatmosEndpointProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchOperaCatmosEndpointByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardOpera/HazardSearchOperaCatmosEndpointByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[OperaCatmosEndpointProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/OperaCatmosEndpointProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchOperaCatmosEndpointByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchOperaCatmosEndpointByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;OperaCatmosEndpointProjectionResponse&gt;, HazardSearchOperaCatmosEndpointByCichemIdError&gt;&gt; HazardSearchOperaCatmosEndpointByCichemIdAsResult(HazardSearchOperaCatmosEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;OperaCerappComparaEndpointProjectionResponse&gt;&gt; HazardSearchOperaCerappComparaEndpointByCichemId(HazardSearchOperaCerappComparaEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemId(
        new HazardSearchOperaCerappComparaEndpointByCichemIdRequest
        {
            CichemId = "CICHEM-001",
            Projection = OperaCerappComparaEndpointProjection.Detail,
        });
    // TODO: Handle 'response' of type IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>
}
catch (ApiException<HazardSearchOperaCerappComparaEndpointByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdAsResult(
    new HazardSearchOperaCerappComparaEndpointByCichemIdRequest
    {
        CichemId = "CICHEM-001",
        Projection = OperaCerappComparaEndpointProjection.Detail,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchOperaCerappComparaEndpointByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardOpera/HazardSearchOperaCerappComparaEndpointByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[OperaCerappComparaEndpointProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/OperaCerappComparaEndpointProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchOperaCerappComparaEndpointByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchOperaCerappComparaEndpointByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;OperaCerappComparaEndpointProjectionResponse&gt;, HazardSearchOperaCerappComparaEndpointByCichemIdError&gt;&gt; HazardSearchOperaCerappComparaEndpointByCichemIdAsResult(HazardSearchOperaCerappComparaEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## HazardSkinSensitization

> Source: [HazardSkinSensitization](src/ChemicalInsightsApi/Api/HazardSkinSensitization.cs)

<details>
<summary><code>Task&lt;SkinSensitizationSummarySearchResponse&gt; HazardBatchSearchSkinSensitizationByCichemId(HazardBatchSearchSkinSensitizationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemId(
        new HazardBatchSearchSkinSensitizationByCichemIdRequest
        {
            Body = new SkinSensitizationByCichemIdBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type SkinSensitizationSummarySearchResponse
}
catch (ApiException<HazardBatchSearchSkinSensitizationByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdAsResult(
    new HazardBatchSearchSkinSensitizationByCichemIdRequest
    {
        Body = new SkinSensitizationByCichemIdBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type SkinSensitizationSummarySearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardBatchSearchSkinSensitizationByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardSkinSensitization/HazardBatchSearchSkinSensitizationByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[SkinSensitizationSummarySearchResponse](src/ChemicalInsightsApi/Models/SkinSensitizationSummarySearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardBatchSearchSkinSensitizationByCichemIdError](src/ChemicalInsightsApi/Errors/HazardBatchSearchSkinSensitizationByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;SkinSensitizationSummarySearchResponse, HazardBatchSearchSkinSensitizationByCichemIdError&gt;&gt; HazardBatchSearchSkinSensitizationByCichemIdAsResult(HazardBatchSearchSkinSensitizationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;SkinSensitizationListResponse&gt; HazardListSkinSensitization(HazardListSkinSensitizationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardSkinSensitization.HazardListSkinSensitization(
        new HazardListSkinSensitizationRequest());
    // TODO: Handle 'response' of type SkinSensitizationListResponse
}
catch (ApiException<HazardListSkinSensitizationError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardSkinSensitization.HazardListSkinSensitizationAsResult(
    new HazardListSkinSensitizationRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type SkinSensitizationListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListSkinSensitizationRequest](src/ChemicalInsightsApi/Requests/HazardSkinSensitization/HazardListSkinSensitizationRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[SkinSensitizationListResponse](src/ChemicalInsightsApi/Models/SkinSensitizationListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListSkinSensitizationError](src/ChemicalInsightsApi/Errors/HazardListSkinSensitizationError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;SkinSensitizationListResponse, HazardListSkinSensitizationError&gt;&gt; HazardListSkinSensitizationAsResult(HazardListSkinSensitizationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;SkinSensitizationSummarySearchResponse&gt; HazardSearchSkinSensitization(HazardSearchSkinSensitizationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardSkinSensitization.HazardSearchSkinSensitization(
        new HazardSearchSkinSensitizationRequest { CichemId = "CICHEM000278713" });
    // TODO: Handle 'response' of type SkinSensitizationSummarySearchResponse
}
catch (ApiException<HazardSearchSkinSensitizationError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardSkinSensitization.HazardSearchSkinSensitizationAsResult(
    new HazardSearchSkinSensitizationRequest { CichemId = "CICHEM000278713" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type SkinSensitizationSummarySearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchSkinSensitizationRequest](src/ChemicalInsightsApi/Requests/HazardSkinSensitization/HazardSearchSkinSensitizationRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[SkinSensitizationSummarySearchResponse](src/ChemicalInsightsApi/Models/SkinSensitizationSummarySearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchSkinSensitizationError](src/ChemicalInsightsApi/Errors/HazardSearchSkinSensitizationError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationError&gt;&gt; HazardSearchSkinSensitizationAsResult(HazardSearchSkinSensitizationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;SkinSensitizationSummarySearchResponse&gt; HazardSearchSkinSensitizationByCichemId(HazardSearchSkinSensitizationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardSkinSensitization.HazardSearchSkinSensitizationByCichemId(
        new HazardSearchSkinSensitizationByCichemIdRequest { CichemId = "CICHEM000278713" });
    // TODO: Handle 'response' of type SkinSensitizationSummarySearchResponse
}
catch (ApiException<HazardSearchSkinSensitizationByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdAsResult(
    new HazardSearchSkinSensitizationByCichemIdRequest { CichemId = "CICHEM000278713" });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type SkinSensitizationSummarySearchResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchSkinSensitizationByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardSkinSensitization/HazardSearchSkinSensitizationByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[SkinSensitizationSummarySearchResponse](src/ChemicalInsightsApi/Models/SkinSensitizationSummarySearchResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchSkinSensitizationByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchSkinSensitizationByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationByCichemIdError&gt;&gt; HazardSearchSkinSensitizationByCichemIdAsResult(HazardSearchSkinSensitizationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## HazardToxCast

> Source: [HazardToxCast](src/ChemicalInsightsApi/Api/HazardToxCast.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;ToxcastArPathwayModelProjectionResponse&gt;&gt; HazardBatchSearchToxcastArPathwayModelByCichemId(HazardBatchSearchToxcastArPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemId(
        new HazardBatchSearchToxcastArPathwayModelByCichemIdRequest
        {
            Projection = ToxcastArPathwayModelProjection.Detail,
            Body = new ToxcastArPathwayModelBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<ToxcastArPathwayModelProjectionResponse>
}
catch (ApiException<HazardBatchSearchToxcastArPathwayModelByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdAsResult(
    new HazardBatchSearchToxcastArPathwayModelByCichemIdRequest
    {
        Projection = ToxcastArPathwayModelProjection.Detail,
        Body = new ToxcastArPathwayModelBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<ToxcastArPathwayModelProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardBatchSearchToxcastArPathwayModelByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardToxCast/HazardBatchSearchToxcastArPathwayModelByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[ToxcastArPathwayModelProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/ToxcastArPathwayModelProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardBatchSearchToxcastArPathwayModelByCichemIdError](src/ChemicalInsightsApi/Errors/HazardBatchSearchToxcastArPathwayModelByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;ToxcastArPathwayModelProjectionResponse&gt;, HazardBatchSearchToxcastArPathwayModelByCichemIdError&gt;&gt; HazardBatchSearchToxcastArPathwayModelByCichemIdAsResult(HazardBatchSearchToxcastArPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;ToxcastErPathwayModelProjectionResponse&gt;&gt; HazardBatchSearchToxcastErPathwayModelByCichemId(HazardBatchSearchToxcastErPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemId(
        new HazardBatchSearchToxcastErPathwayModelByCichemIdRequest
        {
            Projection = ToxcastErPathwayModelProjection.Detail,
            Body = new ToxcastErPathwayModelBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
        });
    // TODO: Handle 'response' of type IReadOnlyList<ToxcastErPathwayModelProjectionResponse>
}
catch (ApiException<HazardBatchSearchToxcastErPathwayModelByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdAsResult(
    new HazardBatchSearchToxcastErPathwayModelByCichemIdRequest
    {
        Projection = ToxcastErPathwayModelProjection.Detail,
        Body = new ToxcastErPathwayModelBatchRequest { CichemIds = ["CICHEM000206011", "CICHEM000204495"] },
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<ToxcastErPathwayModelProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardBatchSearchToxcastErPathwayModelByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardToxCast/HazardBatchSearchToxcastErPathwayModelByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[ToxcastErPathwayModelProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/ToxcastErPathwayModelProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardBatchSearchToxcastErPathwayModelByCichemIdError](src/ChemicalInsightsApi/Errors/HazardBatchSearchToxcastErPathwayModelByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;ToxcastErPathwayModelProjectionResponse&gt;, HazardBatchSearchToxcastErPathwayModelByCichemIdError&gt;&gt; HazardBatchSearchToxcastErPathwayModelByCichemIdAsResult(HazardBatchSearchToxcastErPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ToxcastArPathwayModelListResponse&gt; HazardListToxcastArPathwayModel(HazardListToxcastArPathwayModelRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardToxCast.HazardListToxcastArPathwayModel(
        new HazardListToxcastArPathwayModelRequest());
    // TODO: Handle 'response' of type ToxcastArPathwayModelListResponse
}
catch (ApiException<HazardListToxcastArPathwayModelError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardToxCast.HazardListToxcastArPathwayModelAsResult(
    new HazardListToxcastArPathwayModelRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ToxcastArPathwayModelListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListToxcastArPathwayModelRequest](src/ChemicalInsightsApi/Requests/HazardToxCast/HazardListToxcastArPathwayModelRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ToxcastArPathwayModelListResponse](src/ChemicalInsightsApi/Models/ToxcastArPathwayModelListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListToxcastArPathwayModelError](src/ChemicalInsightsApi/Errors/HazardListToxcastArPathwayModelError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ToxcastArPathwayModelListResponse, HazardListToxcastArPathwayModelError&gt;&gt; HazardListToxcastArPathwayModelAsResult(HazardListToxcastArPathwayModelRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;ToxcastErPathwayModelListResponse&gt; HazardListToxcastErPathwayModel(HazardListToxcastErPathwayModelRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardToxCast.HazardListToxcastErPathwayModel(
        new HazardListToxcastErPathwayModelRequest());
    // TODO: Handle 'response' of type ToxcastErPathwayModelListResponse
}
catch (ApiException<HazardListToxcastErPathwayModelError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardToxCast.HazardListToxcastErPathwayModelAsResult(
    new HazardListToxcastErPathwayModelRequest());
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ToxcastErPathwayModelListResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardListToxcastErPathwayModelRequest](src/ChemicalInsightsApi/Requests/HazardToxCast/HazardListToxcastErPathwayModelRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ToxcastErPathwayModelListResponse](src/ChemicalInsightsApi/Models/ToxcastErPathwayModelListResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardListToxcastErPathwayModelError](src/ChemicalInsightsApi/Errors/HazardListToxcastErPathwayModelError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ToxcastErPathwayModelListResponse, HazardListToxcastErPathwayModelError&gt;&gt; HazardListToxcastErPathwayModelAsResult(HazardListToxcastErPathwayModelRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;ToxcastArPathwayModelProjectionResponse&gt;&gt; HazardSearchToxcastArPathwayModelByCichemId(HazardSearchToxcastArPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardToxCast.HazardSearchToxcastArPathwayModelByCichemId(
        new HazardSearchToxcastArPathwayModelByCichemIdRequest
        {
            CichemId = "CICHEM_12345",
            Projection = ToxcastArPathwayModelProjection.Detail,
        });
    // TODO: Handle 'response' of type IReadOnlyList<ToxcastArPathwayModelProjectionResponse>
}
catch (ApiException<HazardSearchToxcastArPathwayModelByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdAsResult(
    new HazardSearchToxcastArPathwayModelByCichemIdRequest
    {
        CichemId = "CICHEM_12345",
        Projection = ToxcastArPathwayModelProjection.Detail,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<ToxcastArPathwayModelProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchToxcastArPathwayModelByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardToxCast/HazardSearchToxcastArPathwayModelByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[ToxcastArPathwayModelProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/ToxcastArPathwayModelProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchToxcastArPathwayModelByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchToxcastArPathwayModelByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;ToxcastArPathwayModelProjectionResponse&gt;, HazardSearchToxcastArPathwayModelByCichemIdError&gt;&gt; HazardSearchToxcastArPathwayModelByCichemIdAsResult(HazardSearchToxcastArPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;ToxcastErPathwayModelProjectionResponse&gt;&gt; HazardSearchToxcastErPathwayModelByCichemId(HazardSearchToxcastErPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.HazardToxCast.HazardSearchToxcastErPathwayModelByCichemId(
        new HazardSearchToxcastErPathwayModelByCichemIdRequest
        {
            CichemId = "CICHEM_12345",
            Projection = ToxcastErPathwayModelProjection.Detail,
        });
    // TODO: Handle 'response' of type IReadOnlyList<ToxcastErPathwayModelProjectionResponse>
}
catch (ApiException<HazardSearchToxcastErPathwayModelByCichemIdError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdAsResult(
    new HazardSearchToxcastErPathwayModelByCichemIdRequest
    {
        CichemId = "CICHEM_12345",
        Projection = ToxcastErPathwayModelProjection.Detail,
    });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<ToxcastErPathwayModelProjectionResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[HazardSearchToxcastErPathwayModelByCichemIdRequest](src/ChemicalInsightsApi/Requests/HazardToxCast/HazardSearchToxcastErPathwayModelByCichemIdRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[ToxcastErPathwayModelProjectionResponse](src/ChemicalInsightsApi/Models/OneOf/ToxcastErPathwayModelProjectionResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[HazardSearchToxcastErPathwayModelByCichemIdError](src/ChemicalInsightsApi/Errors/HazardSearchToxcastErPathwayModelByCichemIdError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;ToxcastErPathwayModelProjectionResponse&gt;, HazardSearchToxcastErPathwayModelByCichemIdError&gt;&gt; HazardSearchToxcastErPathwayModelByCichemIdAsResult(HazardSearchToxcastErPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## PlatformApiKeys

> Source: [PlatformApiKeys](src/ChemicalInsightsApi/Api/PlatformApiKeys.cs)

<details>
<summary><code>Task&lt;ApiKeyRequestResponse&gt; RequestApiKey(RequestApiKeyRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.PlatformApiKeys.RequestApiKey(new RequestApiKeyRequest { Body = new ApiKeyRequest() });
    // TODO: Handle 'response' of type ApiKeyRequestResponse
}
catch (ApiException<RequestApiKeyError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.PlatformApiKeys.RequestApiKeyAsResult(new RequestApiKeyRequest
{
    Body = new ApiKeyRequest(),
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type ApiKeyRequestResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[RequestApiKeyRequest](src/ChemicalInsightsApi/Requests/PlatformApiKeys/RequestApiKeyRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[ApiKeyRequestResponse](src/ChemicalInsightsApi/Models/ApiKeyRequestResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[RequestApiKeyError](src/ChemicalInsightsApi/Errors/RequestApiKeyError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;ApiKeyRequestResponse, RequestApiKeyError&gt;&gt; RequestApiKeyAsResult(RequestApiKeyRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

## PlatformUiConfig

> Source: [PlatformUiConfig](src/ChemicalInsightsApi/Api/PlatformUiConfig.cs)

<details>
<summary><code>Task&lt;IReadOnlyList&lt;GridColumnCreatedResponse&gt;&gt; CreateColumns(CreateColumnsRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.PlatformUiConfig.CreateColumns(new CreateColumnsRequest
    {
        GridKey = "study-results",
        Body = [new GridColumnConfigRequest()],
    });
    // TODO: Handle 'response' of type IReadOnlyList<GridColumnCreatedResponse>
}
catch (ApiException<CreateColumnsError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.PlatformUiConfig.CreateColumnsAsResult(new CreateColumnsRequest
{
    GridKey = "study-results",
    Body = [new GridColumnConfigRequest()],
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<GridColumnCreatedResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[CreateColumnsRequest](src/ChemicalInsightsApi/Requests/PlatformUiConfig/CreateColumnsRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[GridColumnCreatedResponse](src/ChemicalInsightsApi/Models/GridColumnCreatedResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[CreateColumnsError](src/ChemicalInsightsApi/Errors/CreateColumnsError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;GridColumnCreatedResponse&gt;, CreateColumnsError&gt;&gt; CreateColumnsAsResult(CreateColumnsRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;GridConfigResponse&gt; CreateGrid(CreateGridRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.PlatformUiConfig.CreateGrid(new CreateGridRequest { Body = new GridConfigRequest() });
    // TODO: Handle 'response' of type GridConfigResponse
}
catch (ApiException<CreateGridError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.PlatformUiConfig.CreateGridAsResult(new CreateGridRequest { Body = new GridConfigRequest() });
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type GridConfigResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[CreateGridRequest](src/ChemicalInsightsApi/Requests/PlatformUiConfig/CreateGridRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[GridConfigResponse](src/ChemicalInsightsApi/Models/GridConfigResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[CreateGridError](src/ChemicalInsightsApi/Errors/CreateGridError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;GridConfigResponse, CreateGridError&gt;&gt; CreateGridAsResult(CreateGridRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;HelpContentResponse&gt;&gt; GetAllHelpContent(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.PlatformUiConfig.GetAllHelpContent();
    // TODO: Handle 'response' of type IReadOnlyList<HelpContentResponse>
}
catch (ApiException<GetAllHelpContentError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.PlatformUiConfig.GetAllHelpContentAsResult();
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<HelpContentResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[HelpContentResponse](src/ChemicalInsightsApi/Models/HelpContentResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[GetAllHelpContentError](src/ChemicalInsightsApi/Errors/GetAllHelpContentError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;HelpContentResponse&gt;, GetAllHelpContentError&gt;&gt; GetAllHelpContentAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;IReadOnlyList&lt;LinkSpecResponse&gt;&gt; GetAllLinkSpecs(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.PlatformUiConfig.GetAllLinkSpecs();
    // TODO: Handle 'response' of type IReadOnlyList<LinkSpecResponse>
}
catch (ApiException<GetAllLinkSpecsError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.PlatformUiConfig.GetAllLinkSpecsAsResult();
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type IReadOnlyList<LinkSpecResponse>
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>IReadOnlyList&lt;[LinkSpecResponse](src/ChemicalInsightsApi/Models/LinkSpecResponse.cs)&gt;</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[GetAllLinkSpecsError](src/ChemicalInsightsApi/Errors/GetAllLinkSpecsError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;IReadOnlyList&lt;LinkSpecResponse&gt;, GetAllLinkSpecsError&gt;&gt; GetAllLinkSpecsAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

<details>
<summary><code>Task&lt;GridConfigResponse&gt; GetByGridKey(GetByGridKeyRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code></summary>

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

```csharp
try
{
    var response = await client.PlatformUiConfig.GetByGridKey(new GetByGridKeyRequest
    {
        GridKey = "traditional-toxicity-results",
    });
    // TODO: Handle 'response' of type GridConfigResponse
}
catch (ApiException<GetByGridKeyError> ex)
{
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // TODO: Handle 'error' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Usage as result

<dl>
<dd>

```csharp
var result = await client.PlatformUiConfig.GetByGridKeyAsResult(new GetByGridKeyRequest
{
    GridKey = "traditional-toxicity-results",
});
// TODO: Use 'result.StatusCode' and 'result.Headers' to read the raw response status and headers
if (result.TryGetResponse(out var response))
{
    // TODO: Handle 'response' of type GridConfigResponse
}
else if (result.TryGetError(out var error))
{
    if (error.TryGetProblemDetail(out var payload))
    {
        // TODO: Handle 'payload' of type ProblemDetail
    }
}
```

</dd>
</dl>

### Request

<dl>
<dd>

<code>[GetByGridKeyRequest](src/ChemicalInsightsApi/Requests/PlatformUiConfig/GetByGridKeyRequest.cs)</code>

</dd>
</dl>

### Response

<dl>
<dd>

**OnSuccess**: <code>[GridConfigResponse](src/ChemicalInsightsApi/Models/GridConfigResponse.cs)</code>

**OnError**: <code>[ApiException](src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs)&lt;[GetByGridKeyError](src/ChemicalInsightsApi/Errors/GetByGridKeyError.cs)&gt;</code>

**AsResult**: <code>Task&lt;ApiResult&lt;GridConfigResponse, GetByGridKeyError&gt;&gt; GetByGridKeyAsResult(GetByGridKeyRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default);</code>

</dd>
</dl>

</dd>
</dl>

</details>

