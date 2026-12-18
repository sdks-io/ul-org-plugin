import type { ClientOptions } from "./client-options.js";
import type { AuthScheme } from "./core/api-request.js";
import { apiKeyHeaderAuth, apiKeyQueryAuth } from "./core/auth/schemes.js";
import { environmentVariable } from "./core/runtime-environment.js";

export type AuthSchemes = {
  readonly apiKeyHeader: AuthScheme;
  readonly apiKeyQuery: AuthScheme;
};

export function buildAuthSchemes(options: ClientOptions): AuthSchemes {
  return {
    apiKeyHeader: apiKeyHeaderAuth("apiKeyHeader", {
      name: "x-api-key",
      secret: options.apiKeyHeader ?? environmentVariable("CHEMICAL_INSIGHTS_API_API_KEY_HEADER"),
    }),
    apiKeyQuery: apiKeyQueryAuth("apiKeyQuery", {
      name: "api_key",
      secret: options.apiKeyQuery ?? environmentVariable("CHEMICAL_INSIGHTS_API_API_KEY_QUERY"),
    }),
  };
}
