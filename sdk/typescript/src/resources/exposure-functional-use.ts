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
  functionalUseBatchRequestInternalSchema,
  type FunctionalUseBatchRequest,
} from "../models/functional-use-batch-request.js";
import {
  functionalUseFullSearchResponseSchema,
  type FunctionalUseFullSearchResponse,
} from "../models/functional-use-full-search-response.js";
import {
  functionalUseListResponseInternalSchema,
  type FunctionalUseListResponse,
} from "../models/functional-use-list-response.js";
import {
  functionalUseResponseSchema,
  type FunctionalUseResponse,
} from "../models/functional-use-response.js";
import {
  predictedFunctionalUseBatchRequestInternalSchema,
  type PredictedFunctionalUseBatchRequest,
} from "../models/predicted-functional-use-batch-request.js";
import {
  predictedFunctionalUseFullSearchResponseSchema,
  type PredictedFunctionalUseFullSearchResponse,
} from "../models/predicted-functional-use-full-search-response.js";
import {
  predictedFunctionalUseListResponseInternalSchema,
  type PredictedFunctionalUseListResponse,
} from "../models/predicted-functional-use-list-response.js";
import {
  predictedFunctionalUseResponseSchema,
  type PredictedFunctionalUseResponse,
} from "../models/predicted-functional-use-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import type { Servers } from "../servers.js";

/**
 * Collected and predicted functional use data.
 */
export class ExposureFunctionalUse {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search collected functional use data by cichem_id
   *
   * @remarks
   * Returns collected functional use data records for a batch of Chemical Insights Chemical
   * Identifiers.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdError}
   * when the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchCollectedFunctionalUseByCichemId(
    request: ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    FunctionalUseFullSearchResponse,
    ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/use/functional/collected/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: functionalUseBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: functionalUseFullSearchResponseSchema },
        errorFactory: ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search predicted functional use by cichem_id
   *
   * @remarks
   * Returns predicted functional use for a batch of Chemical Insights Chemical Identifiers.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdError}
   * when the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchPredictedFunctionalUseByCichemId(
    request: ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    PredictedFunctionalUseFullSearchResponse,
    ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/use/functional/predicted/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: predictedFunctionalUseBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: predictedFunctionalUseFullSearchResponseSchema },
        errorFactory: ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdError,
      },
      options,
    );
  }

  /**
   * List collected functional use records
   *
   * @remarks
   * Returns full collected functional use records ordered by cichem_id and id. total is the page
   * size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page,
   * size and sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureFunctionalUse.ExposureListCollectedFunctionalUseError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListCollectedFunctionalUse(
    request: ExposureFunctionalUse.ExposureListCollectedFunctionalUseRequest = {},
    options?: RequestOptions,
  ): ApiPromise<FunctionalUseListResponse, ExposureFunctionalUse.ExposureListCollectedFunctionalUseError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/functional/collected"),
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
        success: { kind: "json", schema: functionalUseListResponseInternalSchema },
        errorFactory: ExposureFunctionalUse.ExposureListCollectedFunctionalUseError,
      },
      options,
    );
  }

  /**
   * List predicted functional use records
   *
   * @remarks
   * Returns full predicted functional use records ordered by cichem_id and id. total is the page
   * size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page,
   * size and sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureFunctionalUse.ExposureListPredictedFunctionalUseError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListPredictedFunctionalUse(
    request: ExposureFunctionalUse.ExposureListPredictedFunctionalUseRequest = {},
    options?: RequestOptions,
  ): ApiPromise<
    PredictedFunctionalUseListResponse,
    ExposureFunctionalUse.ExposureListPredictedFunctionalUseError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/functional/predicted"),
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
        success: { kind: "json", schema: predictedFunctionalUseListResponseInternalSchema },
        errorFactory: ExposureFunctionalUse.ExposureListPredictedFunctionalUseError,
      },
      options,
    );
  }

  /**
   * Search collected functional use data by CIChem ID
   *
   * @remarks
   * Returns collected functional use data for a given Chemical Insights Chemical Identifier.
   *
   * @returns Search results. Returns 200 with empty array if no records exist for the CIChem ID.
   *
   * @throws {@link ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdError} when
   * the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchCollectedFunctionalUseByCichemId(
    request: ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    FunctionalUseResponse,
    ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/exposure/use/functional/collected/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: functionalUseResponseSchema },
        errorFactory: ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search predicted functional use data by CIChem ID
   *
   * @remarks
   * Returns predicted functional use data for a given Chemical Insights Chemical Identifier.
   *
   * @returns Search results. Returns 200 with empty array if no records exist for the CIChem ID.
   *
   * @throws {@link ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdError} when
   * the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchPredictedFunctionalUseByCichemId(
    request: ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    PredictedFunctionalUseResponse,
    ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/exposure/use/functional/predicted/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: predictedFunctionalUseResponseSchema },
        errorFactory: ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdError,
      },
      options,
    );
  }
}

export namespace ExposureFunctionalUse {
  export type ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest = {
    /** Batch lookup request by cichem_id values */
    body: FunctionalUseBatchRequest;
  };

  export class ExposureBatchSearchCollectedFunctionalUseByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchCollectedFunctionalUseByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest = {
    /** Batch lookup request by cichem_id values */
    body: PredictedFunctionalUseBatchRequest;
  };

  export class ExposureBatchSearchPredictedFunctionalUseByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchPredictedFunctionalUseByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListCollectedFunctionalUseRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListCollectedFunctionalUseRequestSchema: Schema<ExposureListCollectedFunctionalUseRequest> =
    s.lazySchema(() =>
      s.object<ExposureListCollectedFunctionalUseRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListCollectedFunctionalUseError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListCollectedFunctionalUseError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListPredictedFunctionalUseRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListPredictedFunctionalUseRequestSchema: Schema<ExposureListPredictedFunctionalUseRequest> =
    s.lazySchema(() =>
      s.object<ExposureListPredictedFunctionalUseRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListPredictedFunctionalUseError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListPredictedFunctionalUseError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchCollectedFunctionalUseByCichemIdRequest = {
    /** Chemical Insights Chemical Identifier */
    cichemId: string;
  };

  export class ExposureSearchCollectedFunctionalUseByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchCollectedFunctionalUseByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchPredictedFunctionalUseByCichemIdRequest = {
    /** Chemical Insights Chemical Identifier */
    cichemId: string;
  };

  export class ExposureSearchPredictedFunctionalUseByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchPredictedFunctionalUseByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
