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
import {
  emissionCichemIdBatchRequestInternalSchema,
  type EmissionCichemIdBatchRequest,
} from "../models/emission-cichem-id-batch-request.js";
import {
  emissionListResponseInternalSchema,
  type EmissionListResponse,
} from "../models/emission-list-response.js";
import { emissionProjectionSchema, type EmissionProjection } from "../models/emission-projection.js";
import {
  predictedEmissionListResponseInternalSchema,
  type PredictedEmissionListResponse,
} from "../models/predicted-emission-list-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  productionUseListResponseInternalSchema,
  type ProductionUseListResponse,
} from "../models/production-use-list-response.js";
import {
  productionUseProjectionSchema,
  type ProductionUseProjection,
} from "../models/production-use-projection.js";
import {
  emissionProjectionResponseSchema,
  type EmissionProjectionResponse,
} from "../models/unions/emission-projection-response.js";
import {
  predictedEmissionProjectionResponseSchema,
  type PredictedEmissionProjectionResponse,
} from "../models/unions/predicted-emission-projection-response.js";
import {
  productionUseProjectionResponseSchema,
  type ProductionUseProjectionResponse,
} from "../models/unions/production-use-projection-response.js";
import type { Servers } from "../servers.js";

/**
 * Emission, predicted emission and production use data.
 */
export class ExposureEmission {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search emissions by chemical IDs
   *
   * @remarks
   * Returns emission records for multiple chemical IDs. Supports projection selection through the
   * projection query parameter (default detail).
   *
   * @returns Successful response. Returns empty array when no results found.
   *
   * @throws {@link ExposureEmission.ExposureBatchSearchEmissionByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchEmissionByCichemId(
    request: ExposureEmission.ExposureBatchSearchEmissionByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<EmissionProjectionResponse[], ExposureEmission.ExposureBatchSearchEmissionByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/emission/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => emissionProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: emissionCichemIdBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => emissionProjectionResponseSchema)) },
        errorFactory: ExposureEmission.ExposureBatchSearchEmissionByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search predicted emissions by chemical IDs
   *
   * @remarks
   * Returns predicted emission records for multiple chemical IDs. Supports projection selection
   * through the projection query parameter (default detail).
   *
   * @returns Successful response. Returns empty array when no results found.
   *
   * @throws {@link ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchPredictedEmissionByCichemId(
    request: ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    PredictedEmissionProjectionResponse[],
    ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/emission/predicted/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => emissionProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: emissionCichemIdBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => predictedEmissionProjectionResponseSchema)) },
        errorFactory: ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search production and use records by chemical IDs
   *
   * @remarks
   * Returns production and use volume records for multiple chemical IDs. Supports projection
   * selection through the projection query parameter (default detail).
   *
   * @returns Successful response. Returns empty array when no results found.
   *
   * @throws {@link ExposureEmission.ExposureBatchSearchProductionUseByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchProductionUseByCichemId(
    request: ExposureEmission.ExposureBatchSearchProductionUseByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ProductionUseProjectionResponse[],
    ExposureEmission.ExposureBatchSearchProductionUseByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/emission/production-use/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => productionUseProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: emissionCichemIdBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => productionUseProjectionResponseSchema)) },
        errorFactory: ExposureEmission.ExposureBatchSearchProductionUseByCichemIdError,
      },
      options,
    );
  }

  /**
   * List emissions
   *
   * @remarks
   * Returns full emission records ordered by cichem_id and id. total is the page size. Traversal is
   * not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not
   * supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureEmission.ExposureListEmissionError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListEmission(
    request: ExposureEmission.ExposureListEmissionRequest = {},
    options?: RequestOptions,
  ): ApiPromise<EmissionListResponse, ExposureEmission.ExposureListEmissionError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/emission"),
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
        success: { kind: "json", schema: emissionListResponseInternalSchema },
        errorFactory: ExposureEmission.ExposureListEmissionError,
      },
      options,
    );
  }

  /**
   * List predicted emissions
   *
   * @remarks
   * Returns full predicted emission records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and
   * sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureEmission.ExposureListPredictedEmissionError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListPredictedEmission(
    request: ExposureEmission.ExposureListPredictedEmissionRequest = {},
    options?: RequestOptions,
  ): ApiPromise<PredictedEmissionListResponse, ExposureEmission.ExposureListPredictedEmissionError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/emission/predicted"),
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
        success: { kind: "json", schema: predictedEmissionListResponseInternalSchema },
        errorFactory: ExposureEmission.ExposureListPredictedEmissionError,
      },
      options,
    );
  }

  /**
   * List production use records
   *
   * @remarks
   * Returns full production use records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and
   * sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureEmission.ExposureListProductionUseError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListProductionUse(
    request: ExposureEmission.ExposureListProductionUseRequest = {},
    options?: RequestOptions,
  ): ApiPromise<ProductionUseListResponse, ExposureEmission.ExposureListProductionUseError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/emission/production-use"),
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
        success: { kind: "json", schema: productionUseListResponseInternalSchema },
        errorFactory: ExposureEmission.ExposureListProductionUseError,
      },
      options,
    );
  }

  /**
   * Search emissions by chemical ID
   *
   * @remarks
   * Returns emission records for the given chemical ID. Supports optional projection parameter to
   * control response detail level (default detail).
   *
   * @returns Successful response. Returns empty array when no results found.
   *
   * @throws {@link ExposureEmission.ExposureSearchEmissionByCichemIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchEmissionByCichemId(
    request: ExposureEmission.ExposureSearchEmissionByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<EmissionProjectionResponse[], ExposureEmission.ExposureSearchEmissionByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/emission/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => emissionProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => emissionProjectionResponseSchema)) },
        errorFactory: ExposureEmission.ExposureSearchEmissionByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search predicted emissions by chemical ID
   *
   * @remarks
   * Returns predicted emission records for the given chemical ID. Supports optional projection
   * parameter to control response detail level.
   *
   * @returns Successful response. Returns empty array when no results found.
   *
   * @throws {@link ExposureEmission.ExposureSearchPredictedEmissionByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchPredictedEmissionByCichemId(
    request: ExposureEmission.ExposureSearchPredictedEmissionByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    EmissionProjectionResponse[],
    ExposureEmission.ExposureSearchPredictedEmissionByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/emission/predicted/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => emissionProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => emissionProjectionResponseSchema)) },
        errorFactory: ExposureEmission.ExposureSearchPredictedEmissionByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search production and use records by chemical ID
   *
   * @remarks
   * Returns production and use volume records for the given chemical ID. Supports optional
   * projection parameter to control response detail level.
   *
   * @returns Successful response. Returns empty array when no results found.
   *
   * @throws {@link ExposureEmission.ExposureSearchProductionUseByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchProductionUseByCichemId(
    request: ExposureEmission.ExposureSearchProductionUseByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ProductionUseProjectionResponse[],
    ExposureEmission.ExposureSearchProductionUseByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/exposure/emission/production-use/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => productionUseProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => productionUseProjectionResponseSchema)) },
        errorFactory: ExposureEmission.ExposureSearchProductionUseByCichemIdError,
      },
      options,
    );
  }
}

export namespace ExposureEmission {
  export type ExposureBatchSearchEmissionByCichemIdRequest = {
    /**
     * Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
     * uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
     */
    projection?: EmissionProjection;
    /** Batch request with chemical IDs */
    body: EmissionCichemIdBatchRequest;
  };

  export class ExposureBatchSearchEmissionByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchEmissionByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureBatchSearchPredictedEmissionByCichemIdRequest = {
    /**
     * Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
     * uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
     */
    projection?: EmissionProjection;
    /** Batch request with chemical IDs */
    body: EmissionCichemIdBatchRequest;
  };

  export class ExposureBatchSearchPredictedEmissionByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchPredictedEmissionByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureBatchSearchProductionUseByCichemIdRequest = {
    /**
     * Case-insensitive response projection. Values: detail (default), cipher-emission-summary,
     * cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are
     * also accepted.
     */
    projection?: ProductionUseProjection;
    /** Batch request with chemical IDs */
    body: EmissionCichemIdBatchRequest;
  };

  export class ExposureBatchSearchProductionUseByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchProductionUseByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListEmissionRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListEmissionRequestSchema: Schema<ExposureListEmissionRequest> = s.lazySchema(() =>
    s.object<ExposureListEmissionRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class ExposureListEmissionError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListEmissionError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListPredictedEmissionRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListPredictedEmissionRequestSchema: Schema<ExposureListPredictedEmissionRequest> =
    s.lazySchema(() =>
      s.object<ExposureListPredictedEmissionRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListPredictedEmissionError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListPredictedEmissionError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListProductionUseRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListProductionUseRequestSchema: Schema<ExposureListProductionUseRequest> =
    s.lazySchema(() =>
      s.object<ExposureListProductionUseRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListProductionUseError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListProductionUseError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchEmissionByCichemIdRequest = {
    /** Chemical identifier */
    cichemId: string;
    /**
     * Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
     * uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
     */
    projection?: EmissionProjection;
  };

  export class ExposureSearchEmissionByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchEmissionByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchPredictedEmissionByCichemIdRequest = {
    /** Chemical identifier */
    cichemId: string;
    /**
     * Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
     * uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
     */
    projection?: EmissionProjection;
  };

  export class ExposureSearchPredictedEmissionByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchPredictedEmissionByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchProductionUseByCichemIdRequest = {
    /** Chemical identifier */
    cichemId: string;
    /**
     * Case-insensitive response projection. Values: detail (default), cipher-emission-summary,
     * cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are
     * also accepted.
     */
    projection?: ProductionUseProjection;
  };

  export class ExposureSearchProductionUseByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchProductionUseByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
