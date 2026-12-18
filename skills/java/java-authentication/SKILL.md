---
name: "java-authentication"
description: "Load before wiring credentials into the Chemical Insights API Java SDK client, or when a call throws AuthException or comes back 401/403. Covers an API key in a header and an API key in a query parameter: the credential each scheme takes, the builder setter it goes on, the environment variable that fills it when unset, and a startup check that fails fast on a missing secret."
---

# Authenticating the Chemical Insights API Java SDK client

This API authenticates with an API key in a header and an API key in a query parameter. Each scheme is a **setter on `ChemicalInsightsApiClient`'s builder**; set the ones below, then build the client (see `java-client-initialization`).

| Scheme | Setter on `ChemicalInsightsApiClient.builder()` | Credential |
| --- | --- | --- |
| API key (header) | `apiKeyHeader(…)` | `String` |
| API key (query parameter) | `apiKeyQuery(…)` | `String` |

**That table, the provider setter beside each static credential and the environment variables below are the entire authentication surface of this SDK.** `com.chemicalinsightsapi.core.auth` also holds scheme classes this API does not use, so read what is configurable off the setters above rather than off that package.

## API key (header)

**API Provider Notes:**

> API key sent in the x-api-key header. Request one with POST /apikey/request.

The key travels in the `x-api-key` request header, replacing a header of that name already on the request. The header name is fixed — you supply only the value:

```java
ChemicalInsightsApiClient client = ChemicalInsightsApiClient.builder()
        .apiKeyHeader("API_KEY")
        .build();
```

## API key (query parameter)

**API Provider Notes:**

> API key sent as the api_key query parameter. The header is preferred.

The key is appended to every request as the `api_key` query parameter, percent-encoded. The parameter name is fixed — you supply only the value:

```java
ChemicalInsightsApiClient client = ChemicalInsightsApiClient.builder()
        .apiKeyQuery("API_KEY")
        .build();
```

⚠ **A query-string credential is logged by everything on the path.** Proxies, CDNs, load balancers and the provider's own access logs record full URLs, and so does an interceptor on an `okhttp3.OkHttpClient` you pass to the builder; the SDK's own exception messages leave the query string out. Treat the key as exposed to your infrastructure, and rotate it on that basis.

## Credential providers

Every static credential above has a companion **provider** setter on `ChemicalInsightsApiClient`'s builder: a `java.util.function.Supplier` the SDK asks on every request, for a secret that rotates while the process runs. Set it instead of the credential — a provider wins over both the credential setter and its environment variable. In the sample below the table, `secrets` stands for your secret store.

| Credential | Provider | Type |
| --- | --- | --- |
| `apiKeyHeader(…)` | `apiKeyHeaderProvider(…)` | `Supplier<String>` |
| `apiKeyQuery(…)` | `apiKeyQueryProvider(…)` | `Supplier<String>` |

```java
ChemicalInsightsApiClient client = ChemicalInsightsApiClient.builder()
        .apiKeyHeaderProvider(() -> secrets.read("api-key"))
        .build();
```

- The provider is asked on every attempt — retries and the re-send after a `401` included — just before the request is sent, and before the per-attempt `timeout` starts, so it is never timed: keep it fast, and cache in your own code when the source is slow.
- A provider that returns `null` means the credential is unavailable for that call: the call fails with `AuthException` naming the scheme, even on an operation that accepts anonymous callers. Under **OR**, the next configured alternative is tried first.
- A provider that throws fails the call with `AuthException` wrapping the exception; under **OR**, the next configured alternative is tried first.

## Combining the schemes

This SDK has more than one credential setter, and its operations compose them; you choose by which setters you call on `ChemicalInsightsApiClient`'s builder.

**OR — alternatives, in the order the API lists them.** Schemes with **no credential configured are skipped, not tried**; the first configured scheme that applies wins, and a configured one that fails falls through to the next. `AuthException` is thrown when none is configured, naming every alternative, or when every configured one fails. Configure exactly the one you intend to use — an extra credential set "just in case" changes which scheme authenticates the call. **Which one that is, is not a preference:** each scheme's **API Provider Notes** above are where the provider states when its scheme applies.

## Operations that need no credentials

Some operations on this API are public: they send no credential, whatever you set on the builder. You still build the same client — there is no separate unauthenticated client — and the credentials you configured are simply not applied to those calls.

## Environment variables

A credential the builder does not set is read from an environment variable when the client is built — the SDK name in upper snake case, the setter name in upper snake case, and for a multi-member credential the member:

| Builder setter | Environment variables |
| --- | --- |
| `apiKeyHeader(…)` | `CHEMICAL_INSIGHTS_API_API_KEY_HEADER` |
| `apiKeyQuery(…)` | `CHEMICAL_INSIGHTS_API_API_KEY_QUERY` |

- A value set on the builder always wins over the environment.
- A variable that is unset, empty or whitespace counts as not configured; any other value is used as it is, untrimmed.
- Variables are read once, when the client is built. Changing them afterwards has no effect on an existing client.

## ⚠ Missing credentials must stop the app from starting

⚠ **Configure nothing and the first call that needs the credential throws.** A credential that nothing fills — the builder, a provider or an environment variable — fails the call with `AuthException` before anything is sent, naming the scheme. That is a request-time failure for a deployment fault: catch it at startup instead.

**Validate at startup and refuse to boot.** Read the credentials into your own settings before the client is built — `settings` below stands for wherever your app reads its configuration — and stop the process when one is missing:

```java
String apiKeyHeader = settings.get("CHEMICAL_INSIGHTS_API_API_KEY_HEADER");
if (apiKeyHeader == null || apiKeyHeader.trim().isEmpty()) {
    throw new IllegalStateException(
            "CHEMICAL_INSIGHTS_API_API_KEY_HEADER is not configured. Set it in the environment or your secret store "
                    + "before starting the app.");
}
```

In a Spring Boot application, a `@ConfigurationProperties` class annotated `@Validated`, with `@NotBlank` on each credential, fails the same way while the context starts, before the app serves anything.

**If the SDK's environment variables supply the credential**, check the variable itself with the same guard before the client is built — the **Or environment variable** column below names it.

**If a provider supplies the credential**, there is nothing to check at startup: the supplier is asked on every request, so the check belongs where it reads the secret, and a provider that returns `null` fails the call with `AuthException`.

Three rules for the message it fails with:

- **Name the missing setting**, so the operator knows what to set — `"CHEMICAL_INSIGHTS_API_API_KEY_HEADER is not configured"`, not `"authentication failed"`.
- **Never echo the value**, present or absent — no length, no prefix, no masked form. A "configured: AC1234…" line is a secret in a log.
- **Do not fall back to a default, a placeholder, or an unauthenticated client.** Booting degraded hides the fault and pushes it to the first caller.

Check every value **the scheme you chose** needs. The rows below are not one checklist: the schemes above are alternatives, so a row belonging to a scheme you are not using needs no value at all, and demanding one at startup blocks a boot that would have worked. Validate the rows whose setter you call, and no others:

| Value to validate | Feeds builder setter | Or environment variable |
| --- | --- | --- |
| `apiKeyHeader` | `apiKeyHeader(…)` | `CHEMICAL_INSIGHTS_API_API_KEY_HEADER` |
| `apiKeyQuery` | `apiKeyQuery(…)` | `CHEMICAL_INSIGHTS_API_API_KEY_QUERY` |

## Notes

- Set credentials on the builder **before** `build()`. The client's configuration is fixed once it is built, and no call takes credentials of its own. A provider is the one way to change a static credential without a new client: the supplier is asked on every request, so a rotated secret reaches the next call (see **Credential providers**).
- Keep secrets out of source — load them from the environment, a secret store, or your framework's configuration instead of hardcoding — or leave the setter uncalled and let the SDK read its environment variable (see **Environment variables**).

