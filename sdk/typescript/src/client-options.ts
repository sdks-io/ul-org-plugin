import type { SecretProvider } from "./core/auth/credentials.js";
import type { CoreClientOptions } from "./core/client-options.js";

export type ClientOptions = SdkClientOptions & CoreClientOptions;

type SdkClientOptions = ServerOptions & {
  /**
   * API key sent in the x-api-key header. Request one with POST /apikey/request.
   *
   * @remarks
   * Unset, it is read from `CHEMICAL_INSIGHTS_API_API_KEY_HEADER`.
   */
  readonly apiKeyHeader?: SecretProvider | undefined;
  /**
   * API key sent as the api_key query parameter. The header is preferred.
   *
   * @remarks
   * Unset, it is read from `CHEMICAL_INSIGHTS_API_API_KEY_QUERY`.
   */
  readonly apiKeyQuery?: SecretProvider | undefined;
};

type ServerOptions = {
  readonly serverOptions?: {
    /** prod */
    default?: {
      baseUrl?: string;
    };
    /** prod */
    secondary?: {
      baseUrl?: string;
    };
    /** prod */
    tertiary?: {
      baseUrl?: string;
    };
    /** prod */
    quaternary?: {
      baseUrl?: string;
    };
  };
};
