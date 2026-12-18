<!-- Generated file — do not edit; regenerated with the SDK. -->

# SDK map — Chemical Insights API (.NET)

> A generated table of contents for this SDK. Consult this map and its sub-pages to learn signatures, error types, and server/auth wiring **by lookup**. Model shapes and enum values are *not* duplicated here — the map names the file declaring each type; read the shape there. The compiler is the backstop: a wrong name fails to build.

|  |  |
| --- | --- |
| SDK display name | Chemical Insights API |
| Root namespace | `ChemicalInsightsApi` |
| Target frameworks | `net10.0`, `netstandard2.0` (C# `LangVersion 14`, `Nullable enable`) |
| API spec version | `1.0.0` |
| Generator | APIMatic |

Staleness check: the API spec version above changes when the SDK is regenerated from a new spec. If a lookup here fails to compile, trust the compiler and re-read the source file named in the row.

All `Source` paths on this map and its sub-pages are relative to the **SDK root** — the directory holding this file — never to the page that carries them; the project file is `src/ChemicalInsightsApi/ChemicalInsightsApi.csproj`. Open them as-is from the SDK root, from any page; if the SDK sits under a subdirectory of a larger repo, prefix that subdirectory.

---

## Getting a client

```csharp
var httpClient = new HttpClient { Timeout = Timeout.InfiniteTimeSpan };
// TODO: configure more client options here
var options = new ChemicalInsightsApiClientOptions
{
    ApiKeyHeader = "YOUR_API_KEY",
    ApiKeyQuery = "YOUR_API_KEY",
    Environment = ServerEnvironment.Production,
};
var client = new ChemicalInsightsApiClient(httpClient, options);
```

DI alternative (`services.AddChemicalInsightsApiClient`):

```csharp
services.AddChemicalInsightsApiClient(options =>
{
    options.ApiKeyHeader = "YOUR_API_KEY";
    options.ApiKeyQuery = "YOUR_API_KEY";
    options.Environment = ServerEnvironment.Production;
    // TODO: configure more client options here
});
```

Every API group is a property on the client (e.g. `client.ChemicalCollections`). Source: `src/ChemicalInsightsApi/ChemicalInsightsApiClient.cs`. The only constructor is `ChemicalInsightsApiClient(HttpClient httpClient, ChemicalInsightsApiClientOptions options)`.

All `ChemicalInsightsApiClientOptions` properties (source: `src/ChemicalInsightsApi/ChemicalInsightsApiClientOptions.cs`):

| Property | Type |
| --- | --- |
| `Environment` | `ServerEnvironment` |
| `Retry` | `RetryOptions` |
| `Logging` | `LoggingOptions` |
| `TimeProvider` | `TimeProvider` |
| `Server` | `ServerOptions` |
| `Timeout` | `TimeSpan` |
| `StreamReadTimeout` | `TimeSpan` |
| `Hooks` | `IReadOnlyList<SdkHook>` |
| `ApiKeyHeader` | `string?` |
| `ApiKeyHeaderProvider` | `CredentialProvider<string>?` |
| `ApiKeyQuery` | `string?` |
| `ApiKeyQueryProvider` | `CredentialProvider<string>?` |

`ServerEnvironment` (source: `src/ChemicalInsightsApi/Servers/ServerEnvironment.cs`, namespace `ChemicalInsightsApi.Servers`)

`RetryOptions` members (namespace `ChemicalInsightsApi.Core.Configuration` — add `using ChemicalInsightsApi.Core.Configuration;`; source: `src/ChemicalInsightsApi/Core/Configuration/RetryOptions.cs`; every member has a default, so set only what you change, and `RetryOptions.Disabled()` turns retries off):

| Member | Type | Default |
| --- | --- | --- |
| `StatusCodesToRetry` | `IReadOnlyList<HttpStatusCode>` | 408, 425, 429, 500, 502, 503, 504 |
| `IdempotentMethods` | `IReadOnlyList<HttpMethod>` | `GET`, `HEAD`, `PUT`, `DELETE`, `OPTIONS` |
| `MaxRetries` | `int` | 3 |
| `Delay` | `TimeSpan` | 1 s |
| `BackoffFactor` | `double` | 2 |
| `MaxJitter` | `TimeSpan` | 500 ms |

---

## Error-handling model (read once — applies to every operation)

Operations are **throw-based**. On an error status the SDK throws `ApiException<TError>` (`src/ChemicalInsightsApi/Core/Exceptions/ApiException.cs`, namespace `ChemicalInsightsApi.Core.Exceptions`) exposing `.Error` of type `TError` beside the `StatusCode`, `Headers` and `ContentType` of the response. There are two cases:

- **Case A — typed error.** `TError` is a generated `…Error : ApiError` class (namespace `ChemicalInsightsApi.Errors`) with status-specific `TryGet…(out …)` accessors (each returns `true` when that shape is present) plus the inherited `TryGetRawError([NotNullWhen(true)] out RawError? error)` fallback, and an exhaustive `Match` pair — `Match<TResult>(Func<T, TResult> on{Arm}…, Func<RawError, TResult> otherwise)` and its `Action` twin — with one `on…` arm per accessor, in the ordinal order of their names, and a required `otherwise` that receives the `RawError` of a status the operation does not declare. The operation blocks name the exact `TryGet…` methods and the HTTP status each maps to.
- **Case B — raw error.** `TError` is `RawError` (`src/ChemicalInsightsApi/Core/ErrorResponse/RawError.cs`, namespace `ChemicalInsightsApi.Core.ErrorResponse`): `StatusCode: HttpStatusCode` · `ReadAsBytes(): ReadOnlyMemory<byte>` · `ReadAsString(): string` · `ReadAsJson<T>(): T?`.

⚠ Each of the three lives in its own namespace. `src/ChemicalInsightsApi/Core/` holds several namespaces, so a catch block naming `ApiException<T>`, a typed `{Operation}Error` and `RawError` together needs a `using` for each.

`ApiException<TError>` is one leaf of the `SdkException` family (`src/ChemicalInsightsApi/Core/Exceptions/SdkException.cs`): a request that produced no usable response surfaces as `SdkConnectionException` or `SdkTimeoutException`, a body that does not match its declared type as `ResponseDeserializationException`, and a required credential that is not configured, or one that could not be applied, as `AuthSchemeException`. Every one of them names the failed call. The full table is in [README → Error Handling](README.md#error-handling).

Core result and error types — public members with their **declared types**, verbatim from source:

| Type | Public members | Source |
| --- | --- | --- |
| `ApiError` — abstract base of the 194 typed error classes in `src/ChemicalInsightsApi/Errors/` | `TryGetRawError([NotNullWhen(true)] out RawError? error): bool` | `src/ChemicalInsightsApi/Core/ErrorResponse/ApiError.cs` |
| `RawError` | `StatusCode: HttpStatusCode` · `ReadAsBytes(): ReadOnlyMemory<byte>` · `ReadAsString(): string` · `ReadAsJson<T>(): T?` | `src/ChemicalInsightsApi/Core/ErrorResponse/RawError.cs` |
| `ApiResult<TResponse, TError>` — what every `…AsResult` sibling returns (namespace `ChemicalInsightsApi.Core.Models`) | `StatusCode: HttpStatusCode` · `Headers: HttpResponseHeaders` · `ContentType: MediaTypeHeaderValue?` · `TryGetResponse([MaybeNullWhen(false)] out TResponse response): bool` · `TryGetError([MaybeNullWhen(false)] out TError error): bool` · `Match<TResult>(Func<TResponse, TResult> onSuccess, Func<TError, TResult> onFailure): TResult` · `Match(Action<TResponse> onSuccess, Action<TError> onFailure): void` · `Deconstruct(out bool isSuccess, [NotNullWhen(true)] out TResponse? response, [NotNullWhen(false)] out TError? error): void` · `GetResponseOrThrow(): TResponse` | `src/ChemicalInsightsApi/Core/Models/ApiResult.cs` |

Every accessor over a reference-type payload, on a typed error and on a `OneOf`/`AnyOf` union alike, is `[NotNullWhen(true)] out T?`: read the value inside the `if`, where the compiler has narrowed it; a value-type payload (`long`, `JsonElement`) stays a bare `out`.

Typed-error payload shapes (the `out` types in each operation page's error-accessor cells) are ordinary records/unions — no special handling. The operation's **Type sources** table gives the file that declares each one; read field names, declared types, and JSON wire names there, as for any other model.

```csharp
try
{
    var response = await client.ChemicalCollections.ChemicalBatchSearchCollectionById(
        new ChemicalBatchSearchCollectionByIdRequest { Body = new ChemicalCollectionByIdRequest() });
}
catch (ApiException<ChemicalBatchSearchCollectionByIdError> ex)
{
    // Case A — typed error
    if (ex.Error.TryGetProblemDetail(out var error))
    {
        // Handle 400, 413, 415, 500
    }
    else if (ex.Error.TryGetRawError(out var raw))
    {
        // Any other error status
    }
}
catch (ApiException<RawError> ex)
{
    // Case B — raw error
    // ex.Error.StatusCode, ex.Error.ReadAsString(), ex.Error.ReadAsJson<T>()
}
```

**Every operation also has a no-throw sibling, `{Operation}AsResult`.** It takes the same parameters and returns `ApiResult<TResponse, TError>` — `Pageable<ApiResult<{Page}, TError>, {Item}>` for a paged operation — holding the response or the same `TError`, with `StatusCode` and `Headers` on a success as well as on an error. It still throws for everything except an error status. It also throws `ResponseDeserializationException` for an error status whose body does not match its declared type. Read a paged sibling with `.AsPages()`: enumerating its items directly stops at a failed page without surfacing the error.

```csharp
var result = await client.ChemicalCollections.ChemicalBatchSearchCollectionByIdAsResult(
    new ChemicalBatchSearchCollectionByIdRequest { Body = new ChemicalCollectionByIdRequest() });
// result.StatusCode and result.Headers are set on a success and on an error
if (result.TryGetResponse(out var response))
{
    // success
}
else if (result.TryGetError(out var error))
{
    // Case A — typed error
    if (error.TryGetProblemDetail(out var payload))
    {
        // Handle 400, 413, 415, 500
    }
    else if (error.TryGetRawError(out var raw))
    {
        // Any other error status
    }
}
```

Of **194 operations**, **194 are Case A (typed)** and **0 are Case B (raw)**.

---

## Operations — by controller (37 groups, 194 operations)

Each links to a sub-page with one row per operation: signature, the request record's required members, query-param wire names (with the serialization style where the spec declares one), return type, the `…AsResult` sibling, error Case A/B, and Case A's typed accessors with their statuses. Each operation also carries a **Type sources** table — every type it names, with the file that declares it — so resolving a body, return, or error payload to its source is a lookup, never a search. `RawError` is excluded there (its members and path are above); an operation with no table names nothing but primitives and `RawError`.

**Each row states what is specific to its operation. Everything below holds for EVERY operation unless that operation's row says otherwise, so a row silent on one of these points is telling you the default here applies — take it and move on rather than opening the source to confirm it.**

| Applies to every operation | Stated where | A row appears only when |
| --- | --- | --- |
| **Two forms** — `Op(…)` returns the response and throws on an error status; `OpAsResult(…)` takes the same parameters and returns `ApiResult<TResponse, TError>` | this page, Error-handling model | never — every operation has both; the block's **Result** line spells the sibling |
| **No SDK paging helper** — the call returns one response, not a `Pageable`, so the SDK never fetches a second page for you. | here; **dotnet-configuration-resilience** § *Pagination* (how to loop pages yourself, and the page cap) | pagination is offered — the block carries a **Pagination** bullet naming the posture (page-, offset-, cursor- or link-based, or the `page`-without-page-size case) |
| **Case B error accessors are always these four** — `StatusCode: HttpStatusCode` · `ReadAsBytes(): ReadOnlyMemory<byte>` · `ReadAsString(): string` · `ReadAsJson<T>(): T?` | the `RawError` row above | never — a `Case B` label always implies exactly these four; Case A rows list their own typed accessors |
| **Server group `Default`** — base URL per Servers & auth below | here | the operation is on another group — its block carries a **Server group** bullet |
| **Inputs are one request record** — an operation that takes input takes a single request record as its first parameter; build it with an object initializer, using the property names in the record's source (its file is in the operation's **Type sources**). A member the row does not list as required is optional or already carries the spec's default | here | never — it always holds |

**The HTTP verb and route live on the operation itself**, in the source file named at the top of its operations page. This map is method-first: the C# method is the interface you call. When something wire-level needs the route — reproducing a raw request, pointing the client at a mock, reading a provider-side log — read it from that file; do not reconstruct it from memory or infer it from the method name.

**The endpoint's behavioural prose lives there too**, as the XML `<remarks>` on the method. Rows here give you the contract — names, types, shapes, errors. Where an operation's *semantics* decide what you must pass — a parameter whose value changes server-side behaviour, an ordering or exclusivity rule between fields — that is what `<remarks>` settles; read it there rather than filling it in from memory.

| Controller (`client.X`) | Ops | Page |
| --- | --- | --- |
| `ChemicalCollections` | 9 | [map/operations/ChemicalCollections.md](map/operations/ChemicalCollections.md) |
| `ChemicalDetails` | 3 | [map/operations/ChemicalDetails.md](map/operations/ChemicalDetails.md) |
| `ChemicalIdentifiers` | 1 | [map/operations/ChemicalIdentifiers.md](map/operations/ChemicalIdentifiers.md) |
| `ChemicalImage` | 1 | [map/operations/ChemicalImage.md](map/operations/ChemicalImage.md) |
| `ChemicalProperties` | 2 | [map/operations/ChemicalProperties.md](map/operations/ChemicalProperties.md) |
| `ChemicalReferenceData` | 2 | [map/operations/ChemicalReferenceData.md](map/operations/ChemicalReferenceData.md) |
| `ChemicalSearch` | 4 | [map/operations/ChemicalSearch.md](map/operations/ChemicalSearch.md) |
| `ExposureCdrConsumer` | 6 | [map/operations/ExposureCdrConsumer.md](map/operations/ExposureCdrConsumer.md) |
| `ExposureCdrIndustrial` | 6 | [map/operations/ExposureCdrIndustrial.md](map/operations/ExposureCdrIndustrial.md) |
| `ExposureCache` | 2 | [map/operations/ExposureCache.md](map/operations/ExposureCache.md) |
| `ExposureEmission` | 9 | [map/operations/ExposureEmission.md](map/operations/ExposureEmission.md) |
| `ExposureFunctionalUse` | 6 | [map/operations/ExposureFunctionalUse.md](map/operations/ExposureFunctionalUse.md) |
| `ExposureHttk` | 3 | [map/operations/ExposureHttk.md](map/operations/ExposureHttk.md) |
| `ExposureIvive` | 6 | [map/operations/ExposureIvive.md](map/operations/ExposureIvive.md) |
| `ExposureIviveInVivo` | 3 | [map/operations/ExposureIviveInVivo.md](map/operations/ExposureIviveInVivo.md) |
| `ExposureInVitroTk` | 3 | [map/operations/ExposureInVitroTk.md](map/operations/ExposureInVitroTk.md) |
| `ExposureIntake` | 11 | [map/operations/ExposureIntake.md](map/operations/ExposureIntake.md) |
| `ExposureListPresence` | 3 | [map/operations/ExposureListPresence.md](map/operations/ExposureListPresence.md) |
| `ExposureMedia` | 8 | [map/operations/ExposureMedia.md](map/operations/ExposureMedia.md) |
| `ExposureProducts` | 6 | [map/operations/ExposureProducts.md](map/operations/ExposureProducts.md) |
| `ExposureTkSummary` | 2 | [map/operations/ExposureTkSummary.md](map/operations/ExposureTkSummary.md) |
| `ExposureUseDefinitions` | 6 | [map/operations/ExposureUseDefinitions.md](map/operations/ExposureUseDefinitions.md) |
| `ExposureUseSummary` | 1 | [map/operations/ExposureUseSummary.md](map/operations/ExposureUseSummary.md) |
| `HazardAssayAnnotation` | 9 | [map/operations/HazardAssayAnnotation.md](map/operations/HazardAssayAnnotation.md) |
| `HazardAssayBioactivity` | 11 | [map/operations/HazardAssayBioactivity.md](map/operations/HazardAssayBioactivity.md) |
| `HazardAssayMc` | 12 | [map/operations/HazardAssayMc.md](map/operations/HazardAssayMc.md) |
| `HazardAssaySc` | 12 | [map/operations/HazardAssaySc.md](map/operations/HazardAssaySc.md) |
| `HazardAssessments` | 6 | [map/operations/HazardAssessments.md](map/operations/HazardAssessments.md) |
| `HazardHtpp` | 9 | [map/operations/HazardHtpp.md](map/operations/HazardHtpp.md) |
| `HazardHttr` | 6 | [map/operations/HazardHttr.md](map/operations/HazardHttr.md) |
| `HazardInVivo` | 3 | [map/operations/HazardInVivo.md](map/operations/HazardInVivo.md) |
| `HazardModelsSummary` | 1 | [map/operations/HazardModelsSummary.md](map/operations/HazardModelsSummary.md) |
| `HazardOpera` | 6 | [map/operations/HazardOpera.md](map/operations/HazardOpera.md) |
| `HazardSkinSensitization` | 4 | [map/operations/HazardSkinSensitization.md](map/operations/HazardSkinSensitization.md) |
| `HazardToxCast` | 6 | [map/operations/HazardToxCast.md](map/operations/HazardToxCast.md) |
| `PlatformApiKeys` | 1 | [map/operations/PlatformApiKeys.md](map/operations/PlatformApiKeys.md) |
| `PlatformUiConfig` | 5 | [map/operations/PlatformUiConfig.md](map/operations/PlatformUiConfig.md) |

---

## Models — where they live, how to build them

**Shapes live only in the source.** Every file under `src/ChemicalInsightsApi/Models/`, `src/ChemicalInsightsApi/Errors/` and `src/ChemicalInsightsApi/Requests/` declares exactly one public type, named after the file, and no two share a name — so a type name *is* its path. Take it from the operation's **Type sources** table, or build it from the kind's directory below. Never grep for a type.

| Group | Count | Directory (file = `<TypeName>.cs`) |
| --- | --- | --- |
| Records (plain `record` data models) | 290 | `src/ChemicalInsightsApi/Models/` |
| Unions (`OneOf`) — variant factories + `TryGet…` + `Match` | 28 | `src/ChemicalInsightsApi/Models/OneOf/` |
| Unions (`AnyOf`) — variant factories + `TryGet…` + `Match` | 2 | `src/ChemicalInsightsApi/Models/AnyOf/` |
| Enums (`OpenStringEnum<T>` / `OpenIntEnum<T>`) — C# member names + wire values | 31 | `src/ChemicalInsightsApi/Models/Enums/` |
| Typed error classes (`: ApiError`, one per Case A operation) | 194 | `src/ChemicalInsightsApi/Errors/` |
| Request records (one per operation that takes input; never serialized) | 186 | `src/ChemicalInsightsApi/Requests/` — a controller's records sit in a folder named after it (an operation with several tags is filed under the first tag it declares) |

Conventions: records are immutable, `init`-only; `required` properties must be set in the object initializer; `T?` is optional. A field's wire name is its `[JsonPropertyName]` and often differs from the C# name (`AmountInCents` ↔ `amount_in_cents`) — read it off the property, don't derive it. `OneOf`/`AnyOf` unions wrap `Optional<T>` variants — build via static factory or implicit conversion, read one variant via `TryGet…(out …)` or branch over all of them with the generated `Match`, which takes one `on{Variant}` handler per variant in declaration order and then `otherwise`, which receives the raw `JsonElement` of a value the SDK could not place: unions are open on read, so an unrecognised discriminator value or a body no variant accepts lands in `TryGetUnknown(out JsonElement)` and re-serializes verbatim; pass handlers by name, and treat an added or moved variant as a breaking change; `AllOf` compositions are not unions — every constituent is a `required` property, so set them all, and those constituent properties carry no `[JsonPropertyName]` and have no wire name of their own, because the generated converter flattens each constituent's own fields directly into the one parent JSON object. Enums are **not** C# enums — use the static members, whose names are PascalCase even when the wire value isn't (`CollectionMethod.Invoice`, not `.invoice`); there is no public factory, so resolve a raw value with `TryGetKnownValue` and branch with the generated `Match`, whose `otherwise` arm receives any value the SDK does not declare.

Namespaces by content type (add `using` accordingly):

| Contents | Namespace |
| --- | --- |
| Client & options (root) | `ChemicalInsightsApi` |
| Operation controllers (`src/ChemicalInsightsApi/Api/`) | `ChemicalInsightsApi.Api` |
| Records (`src/ChemicalInsightsApi/Models/`) | `ChemicalInsightsApi.Models` |
| Enums (`src/ChemicalInsightsApi/Models/Enums/`) | `ChemicalInsightsApi.Models.Enums` |
| OneOf unions (`src/ChemicalInsightsApi/Models/OneOf/`) | `ChemicalInsightsApi.Models.OneOf` |
| AnyOf unions (`src/ChemicalInsightsApi/Models/AnyOf/`) | `ChemicalInsightsApi.Models.AnyOf` |
| Error classes (`src/ChemicalInsightsApi/Errors/`) | `ChemicalInsightsApi.Errors` |
| Request records (`src/ChemicalInsightsApi/Requests/`) | `ChemicalInsightsApi.Requests` — plus `.<Controller>` for a controller's records (an operation with several tags is filed under the first tag it declares) |

---

## Servers & auth

**API key (header `x-api-key`).** Set `options.ApiKeyHeader = "<api_key>"`, or `options.ApiKeyHeaderProvider` to a delegate asked on every request; sent as the `x-api-key` request header. API key sent in the x-api-key header. Request one with POST /apikey/request.

**API key (query `api_key`).** Set `options.ApiKeyQuery = "<api_key>"`, or `options.ApiKeyQueryProvider` to a delegate asked on every request; sent as the `api_key` query parameter. API key sent as the api_key query parameter. The header is preferred.

Operation blocks name their credential in an **Auth** bullet; an operation whose spec declares no scheme carries no such bullet.

- `AND` — every credential listed must be configured; the call fails before anything is sent, naming each one that is not.
- `OR` — the first configured credential that applies is sent, in the order listed; a configured one that fails falls through to the next; when none is configured the call fails before anything is sent, naming all of them.
- `OR anonymous` — the operation accepts anonymous callers: it is authenticated when a whole alternative listed before it is configured (every credential in an AND group), and sent without credentials otherwise.
- `(scopes: …)` — the OAuth2 scopes the operation's token is requested with; a client-credentials scheme mints one token per scope set.

A required credential you never configured fails the call with `AuthSchemeException` before anything is sent, so a `401` on an operation that requires a credential means the server rejected the one that was sent. A credential option left `null` is read from an environment variable when the client is constructed; the README's **Credentials from environment variables** table names them. A value set in code always wins, including the placeholder assignments in the **Getting a client** sample; delete the line for any credential you supply through an environment variable.

**Environments.** `options.Environment` selects the target environment (`src/ChemicalInsightsApi/Servers/ServerEnvironment.cs`):

| Environment | Hosting |
| --- | --- |
| `ServerEnvironment.Production` *(default)* | prod |

**4 server groups.** Base-URL templates and override points (`options.Server.…`):

| Group | `Production` base URL | Override point |
| --- | --- | --- |
| `Default` | `https://api.chemicalinsights.ul.org` | `options.Server.Default.Production.BaseUrl` |
| `Secondary` | `http://localhost:9300` | `options.Server.Secondary.Production.BaseUrl` |
| `Tertiary` | `https://ulri-ci-api-dev-01.azurewebsites.net` | `options.Server.Tertiary.Production.BaseUrl` |
| `Quaternary` | `https://ulri-ci-api-stg-01.azurewebsites.net` | `options.Server.Quaternary.Production.BaseUrl` |

Retry/resilience is configurable via `options.Retry` (`RetryOptions`) and `options.Timeout`, the per-attempt timeout.

