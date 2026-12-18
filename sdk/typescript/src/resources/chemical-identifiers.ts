import type { AuthSchemes } from "../auth-schemes.js";
import { ApiError, type Declared, type Undeclared } from "../core/api-error.js";
import type { ApiPromise } from "../core/api-promise.js";
import type { RequestOptions } from "../core/api-request.js";
import { anyAuth } from "../core/auth/schemes.js";
import type { RawClient } from "../core/raw-client.js";
import type { ErrorDecoders } from "../core/response-decoder.js";
import * as s from "../core/validation/index.js";
import {
  chemicalIdentifierProjectionSchema,
  type ChemicalIdentifierProjection,
} from "../models/chemical-identifier-projection.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  chemicalIdentifierResponseSchema,
  type ChemicalIdentifierResponse,
} from "../models/unions/chemical-identifier-response.js";
import type { Servers } from "../servers.js";

/**
 * Chemical identifier lookup operations.
 */
export class ChemicalIdentifiers {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Search chemical identifiers by cichem id
   *
   * @remarks
   * Returns identifier rows for a cichem id. Projection values are case-insensitive: full (all
   * columns), header (typeName, typeDescription, value, url; displayInHeaderLinks=true; sorted by
   * typeSortOrder), synonyms (typeName, typeDescription, value, url; displayInSynonymsList=true;
   * sorted by value).
   *
   * @returns Lookup result. Returns 200 with an empty array when no rows match.
   *
   * @throws {@link ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalSearchIdentifierByCichemId(
    request: ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<ChemicalIdentifierResponse[], ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/identifiers/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => chemicalIdentifierProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => chemicalIdentifierResponseSchema)) },
        errorFactory: ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdError,
      },
      options,
    );
  }
}

export namespace ChemicalIdentifiers {
  export type ChemicalSearchIdentifierByCichemIdRequest = {
    /** Chemical cichem id */
    cichemId: string;
    /** Case-insensitive response projection. Allowed values: full, header, synonyms. */
    projection?: ChemicalIdentifierProjection;
  };

  export class ChemicalSearchIdentifierByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalSearchIdentifierByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
