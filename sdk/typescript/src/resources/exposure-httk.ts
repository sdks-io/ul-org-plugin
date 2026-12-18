import type { AuthSchemes } from "../auth-schemes.js";
import { ApiError, type Declared, type Undeclared } from "../core/api-error.js";
import type { ApiPromise } from "../core/api-promise.js";
import type { RequestOptions } from "../core/api-request.js";
import { anyAuth } from "../core/auth/schemes.js";
import type { RawClient } from "../core/raw-client.js";
import type { ErrorDecoders } from "../core/response-decoder.js";
import { uuid } from "../core/uuid.js";
import * as s from "../core/validation/index.js";
import type { Schema } from "../core/validation/schema.js";
import { httkBatchRequestInternalSchema, type HttkBatchRequest } from "../models/httk-batch-request.js";
import { httkFullResponseSchema, type HttkFullResponse } from "../models/httk-full-response.js";
import { httkListResponseInternalSchema, type HttkListResponse } from "../models/httk-list-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import type { Servers } from "../servers.js";

/**
 * High-throughput toxicokinetics (HTTK) data.
 */
export class ExposureHttk {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search HTTK data by CiChem ID
   *
   * @remarks
   * Returns toxicokinetic parameters predicted using HTTK models, including chemical half-life and
   * total clearance, for multiple Chemical Insights identifiers.
   *
   * @returns HTTK records found (may be empty array)
   *
   * @throws {@link ExposureHttk.ExposureBatchSearchHttkByCichemIdError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchHttkByCichemId(
    request: ExposureHttk.ExposureBatchSearchHttkByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<HttkFullResponse[], ExposureHttk.ExposureBatchSearchHttkByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/ivive/httk/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: httkBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => httkFullResponseSchema)) },
        errorFactory: ExposureHttk.ExposureBatchSearchHttkByCichemIdError,
      },
      options,
    );
  }

  /**
   * List HTTK records
   *
   * @remarks
   * Returns full HTTK records ordered by cichem_id and id. total is the page size. Traversal is not
   * a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not
   * supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureHttk.ExposureListHttkError} when the API answers with an error status —
   * narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListHttk(
    request: ExposureHttk.ExposureListHttkRequest = {},
    options?: RequestOptions,
  ): ApiPromise<HttkListResponse, ExposureHttk.ExposureListHttkError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/ivive/httk"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          { name: "limit", value: request.limit, schema: s.defaulted(s.int(), 1000) },
          { name: "nextCursor", value: request.nextCursor, schema: s.optional(s.string()) },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: httkListResponseInternalSchema },
        errorFactory: ExposureHttk.ExposureListHttkError,
      },
      options,
    );
  }

  /**
   * Search HTTK data by CiChem ID
   *
   * @remarks
   * Returns toxicokinetic parameters predicted using HTTK models, including chemical half-life and
   * total clearance, for a specific Chemical Insights identifier.
   *
   * @returns HTTK records found (may be empty array)
   *
   * @throws {@link ExposureHttk.ExposureSearchHttkByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchHttkByCichemId(
    request: ExposureHttk.ExposureSearchHttkByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<HttkFullResponse[], ExposureHttk.ExposureSearchHttkByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/ivive/httk/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => httkFullResponseSchema)) },
        errorFactory: ExposureHttk.ExposureSearchHttkByCichemIdError,
      },
      options,
    );
  }
}

export namespace ExposureHttk {
  export type ExposureBatchSearchHttkByCichemIdRequest = {
    /** Batch search request with CiChem IDs */
    body: HttkBatchRequest;
  };

  export class ExposureBatchSearchHttkByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchHttkByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListHttkRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListHttkRequestSchema: Schema<ExposureListHttkRequest> = s.lazySchema(() =>
    s.object<ExposureListHttkRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class ExposureListHttkError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListHttkError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchHttkByCichemIdRequest = {
    /** Internal chemical identifier used by Chemical Insights. */
    cichemId: string;
  };

  export class ExposureSearchHttkByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchHttkByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
