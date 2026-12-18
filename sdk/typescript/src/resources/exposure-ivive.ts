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
import { iviveBatchRequestInternalSchema, type IviveBatchRequest } from "../models/ivive-batch-request.js";
import {
  iviveChemicalBatchRequestInternalSchema,
  type IviveChemicalBatchRequest,
} from "../models/ivive-chemical-batch-request.js";
import {
  iviveChemicalListResponseInternalSchema,
  type IviveChemicalListResponse,
} from "../models/ivive-chemical-list-response.js";
import {
  iviveChemicalProjectionSchema,
  type IviveChemicalProjection,
} from "../models/ivive-chemical-projection.js";
import { iviveFullResponseSchema, type IviveFullResponse } from "../models/ivive-full-response.js";
import { iviveListResponseInternalSchema, type IviveListResponse } from "../models/ivive-list-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  iviveChemicalProjectionResponseSchema,
  type IviveChemicalProjectionResponse,
} from "../models/unions/ivive-chemical-projection-response.js";
import type { Servers } from "../servers.js";

/**
 * In vitro to in vivo extrapolation (IVIVE) chemicals and results.
 */
export class ExposureIvive {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search IVIVE data by CiChem ID
   *
   * @remarks
   * Returns IVIVE factors predicted with HTTK for multiple Chemical Insights identifiers. These
   * factors convert in vitro bioactive concentrations into administered equivalent doses.
   *
   * @returns IVIVE records found (may be empty array)
   *
   * @throws {@link ExposureIvive.ExposureBatchSearchIviveByCichemIdError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchIviveByCichemId(
    request: ExposureIvive.ExposureBatchSearchIviveByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<IviveFullResponse[], ExposureIvive.ExposureBatchSearchIviveByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/ivive/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: iviveBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => iviveFullResponseSchema)) },
        errorFactory: ExposureIvive.ExposureBatchSearchIviveByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search IVIVE chemicals by cichem_id values
   *
   * @remarks
   * Returns physico-chemical property records matching the provided Chemical Insights identifiers.
   * Supports detail (default) and cipher-ivive-chemicals projections, selected by the projection
   * query parameter. The cipher-ivive-chemicals projection uses property-specific ordering. This
   * dataset is intended to be replaced with the ROCprop API.
   *
   * @returns IVIVE chemical records found (or empty array if none match)
   *
   * @throws {@link ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchIviveChemicalByCichemId(
    request: ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    IviveChemicalProjectionResponse[],
    ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/ivive/chemicals/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => iviveChemicalProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: iviveChemicalBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => iviveChemicalProjectionResponseSchema)) },
        errorFactory: ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdError,
      },
      options,
    );
  }

  /**
   * List IVIVE records
   *
   * @remarks
   * Returns full IVIVE records ordered by cichem_id and id. total is the page size. Traversal is
   * not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not
   * supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureIvive.ExposureListIviveError} when the API answers with an error status
   * — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListIvive(
    request: ExposureIvive.ExposureListIviveRequest = {},
    options?: RequestOptions,
  ): ApiPromise<IviveListResponse, ExposureIvive.ExposureListIviveError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/ivive"),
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
        success: { kind: "json", schema: iviveListResponseInternalSchema },
        errorFactory: ExposureIvive.ExposureListIviveError,
      },
      options,
    );
  }

  /**
   * List IVIVE chemical property records
   *
   * @remarks
   * Returns full IVIVE chemical property records ordered by cichem_id and id. total is the page
   * size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page,
   * size and sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureIvive.ExposureListIviveChemicalError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListIviveChemical(
    request: ExposureIvive.ExposureListIviveChemicalRequest = {},
    options?: RequestOptions,
  ): ApiPromise<IviveChemicalListResponse, ExposureIvive.ExposureListIviveChemicalError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/ivive/chemicals"),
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
        success: { kind: "json", schema: iviveChemicalListResponseInternalSchema },
        errorFactory: ExposureIvive.ExposureListIviveChemicalError,
      },
      options,
    );
  }

  /**
   * Search IVIVE data by CiChem ID
   *
   * @remarks
   * Returns IVIVE factors predicted with HTTK for a specific Chemical Insights identifier. These
   * factors convert in vitro bioactive concentrations into administered equivalent doses.
   *
   * @returns IVIVE records found (may be empty array)
   *
   * @throws {@link ExposureIvive.ExposureSearchIviveByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchIviveByCichemId(
    request: ExposureIvive.ExposureSearchIviveByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<IviveFullResponse[], ExposureIvive.ExposureSearchIviveByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/ivive/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => iviveFullResponseSchema)) },
        errorFactory: ExposureIvive.ExposureSearchIviveByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search IVIVE chemicals by cichem_id
   *
   * @remarks
   * Returns physico-chemical property records matching the specified Chemical Insights identifier.
   * Supports detail (default) and cipher-ivive-chemicals projections. This dataset is intended to
   * be replaced with the ROCprop API.
   *
   * @returns IVIVE chemical records found (or empty array if none match)
   *
   * @throws {@link ExposureIvive.ExposureSearchIviveChemicalByCichemIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchIviveChemicalByCichemId(
    request: ExposureIvive.ExposureSearchIviveChemicalByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<IviveChemicalProjectionResponse[], ExposureIvive.ExposureSearchIviveChemicalByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/ivive/chemicals/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => iviveChemicalProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => iviveChemicalProjectionResponseSchema)) },
        errorFactory: ExposureIvive.ExposureSearchIviveChemicalByCichemIdError,
      },
      options,
    );
  }
}

export namespace ExposureIvive {
  export type ExposureBatchSearchIviveByCichemIdRequest = {
    /** Batch search request with CiChem IDs */
    body: IviveBatchRequest;
  };

  export class ExposureBatchSearchIviveByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchIviveByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureBatchSearchIviveChemicalByCichemIdRequest = {
    /**
     * Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with
     * display-formatted values). Case-insensitive. Default: detail.
     */
    projection?: IviveChemicalProjection;
    /**
     * Batch search request with cichem_id values. The cipher-ivive-chemicals projection uses
     * property-specific ordering.
     */
    body: IviveChemicalBatchRequest;
  };

  export class ExposureBatchSearchIviveChemicalByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchIviveChemicalByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListIviveRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListIviveRequestSchema: Schema<ExposureListIviveRequest> = s.lazySchema(() =>
    s.object<ExposureListIviveRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class ExposureListIviveError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListIviveError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListIviveChemicalRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListIviveChemicalRequestSchema: Schema<ExposureListIviveChemicalRequest> =
    s.lazySchema(() =>
      s.object<ExposureListIviveChemicalRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListIviveChemicalError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListIviveChemicalError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchIviveByCichemIdRequest = {
    /** Internal chemical identifier used by Chemical Insights. */
    cichemId: string;
  };

  export class ExposureSearchIviveByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchIviveByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchIviveChemicalByCichemIdRequest = {
    /** Internal chemical identifier used by Chemical Insights. */
    cichemId: string;
    /**
     * Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with
     * display-formatted values). Case-insensitive. Default: detail.
     */
    projection?: IviveChemicalProjection;
  };

  export class ExposureSearchIviveChemicalByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchIviveChemicalByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
