import type { AuthSchemes } from "../auth-schemes.js";
import { ApiError, type Declared, type Undeclared } from "../core/api-error.js";
import type { ApiPromise } from "../core/api-promise.js";
import type { RequestOptions } from "../core/api-request.js";
import { anyAuth } from "../core/auth/schemes.js";
import type { RawClient } from "../core/raw-client.js";
import type { ErrorDecoders } from "../core/response-decoder.js";
import * as s from "../core/validation/index.js";
import {
  identifierTypeResponseSchema,
  type IdentifierTypeResponse,
} from "../models/identifier-type-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import { qcLevelResponseSchema, type QcLevelResponse } from "../models/qc-level-response.js";
import type { Servers } from "../servers.js";

/**
 * Reference lists such as QC levels and identifier types.
 */
export class ChemicalReferenceData {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Get all identifier types
   *
   * @remarks
   * Returns all records from mv_identifier_types ordered by id ascending.
   *
   * @returns Lookup result. Returns 200 with an empty array when no rows exist.
   *
   * @throws {@link ChemicalReferenceData.ChemicalListIdentifierTypeError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalListIdentifierType(
    options?: RequestOptions,
  ): ApiPromise<IdentifierTypeResponse[], ChemicalReferenceData.ChemicalListIdentifierTypeError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/identifier-types"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => identifierTypeResponseSchema)) },
        errorFactory: ChemicalReferenceData.ChemicalListIdentifierTypeError,
      },
      options,
    );
  }

  /**
   * Get all QC levels
   *
   * @remarks
   * Returns all records from mv_qc_levels ordered by weight ascending, then id ascending.
   *
   * @returns Successful response. Returns 200 with empty array when no rows exist.
   *
   * @throws {@link ChemicalReferenceData.ChemicalListQcLevelError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalListQcLevel(
    options?: RequestOptions,
  ): ApiPromise<QcLevelResponse[], ChemicalReferenceData.ChemicalListQcLevelError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/qc-level"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => qcLevelResponseSchema)) },
        errorFactory: ChemicalReferenceData.ChemicalListQcLevelError,
      },
      options,
    );
  }
}

export namespace ChemicalReferenceData {
  export class ChemicalListIdentifierTypeError extends ApiError {
    declare readonly payload: Declared<"problemDetail", ProblemDetail> | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalListIdentifierTypeError> = [
      { on: 500, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export class ChemicalListQcLevelError extends ApiError {
    declare readonly payload: Declared<"problemDetail", ProblemDetail> | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalListQcLevelError> = [
      { on: 500, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
