import { ApiError, type Declared, type Undeclared } from "../core/api-error.js";
import type { ApiPromise } from "../core/api-promise.js";
import type { RequestOptions } from "../core/api-request.js";
import { noneAuth } from "../core/auth/schemes.js";
import type { RawClient } from "../core/raw-client.js";
import type { ErrorDecoders } from "../core/response-decoder.js";
import { uuid } from "../core/uuid.js";
import * as s from "../core/validation/index.js";
import {
  apiKeyRequestResponseSchema,
  type ApiKeyRequestResponse,
} from "../models/api-key-request-response.js";
import { apiKeyRequestSchema, type ApiKeyRequest } from "../models/api-key-request.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import type { Servers } from "../servers.js";

/**
 * Request an API key. Approved keys are sent in the x-api-key header; requests are reviewed by an
 * administrator.
 */
export class PlatformApiKeys {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;

  constructor(rawClient: RawClient, servers: Servers) {
    this.#rawClient = rawClient;
    this.#servers = servers;
  }

  /**
   * Request an API key
   *
   * @remarks
   * Records a request in ci_api.api_keys with status submitted. An administrator reviews the
   * request and approves it. The key is never returned by this endpoint. Only one request is
   * accepted per email address. This endpoint does not require an API key.
   *
   * @returns Request recorded.
   *
   * @throws {@link PlatformApiKeys.RequestApiKeyError} when the API answers with an error status —
   * narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  requestApiKey(
    request: PlatformApiKeys.RequestApiKeyRequest,
    options?: RequestOptions,
  ): ApiPromise<ApiKeyRequestResponse, PlatformApiKeys.RequestApiKeyError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/apikey/request"),
        auth: noneAuth,
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: apiKeyRequestSchema },
      },
      {
        success: { kind: "json", schema: apiKeyRequestResponseSchema },
        errorFactory: PlatformApiKeys.RequestApiKeyError,
      },
      options,
    );
  }
}

export namespace PlatformApiKeys {
  export type RequestApiKeyRequest = {
    /** Requester details. */
    body: ApiKeyRequest;
  };

  export class RequestApiKeyError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Declared<"problemDetail5", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<RequestApiKeyError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 409, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail5", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
