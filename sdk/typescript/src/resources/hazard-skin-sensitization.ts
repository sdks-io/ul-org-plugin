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
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  skinSensitizationByCichemIdBatchRequestInternalSchema,
  type SkinSensitizationByCichemIdBatchRequest,
} from "../models/skin-sensitization-by-cichem-id-batch-request.js";
import {
  skinSensitizationListResponseInternalSchema,
  type SkinSensitizationListResponse,
} from "../models/skin-sensitization-list-response.js";
import {
  skinSensitizationSummarySearchResponseSchema,
  type SkinSensitizationSummarySearchResponse,
} from "../models/skin-sensitization-summary-search-response.js";
import type { Servers } from "../servers.js";

/**
 * Skin sensitization data.
 */
export class HazardSkinSensitization {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search skin sensitization by cichem_id
   *
   * @remarks
   * Returns all skin sensitization records for a batch of Chemical Insights Unique Chemical IDs.
   * Results have no guaranteed order.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdError} when
   * the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardBatchSearchSkinSensitizationByCichemId(
    request: HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    SkinSensitizationSummarySearchResponse,
    HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/hazard/skin-sensitization/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: {
          kind: "json",
          value: request.body,
          schema: skinSensitizationByCichemIdBatchRequestInternalSchema,
        },
      },
      {
        success: { kind: "json", schema: skinSensitizationSummarySearchResponseSchema },
        errorFactory: HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdError,
      },
      options,
    );
  }

  /**
   * List skin sensitization records
   *
   * @remarks
   * Returns skin sensitization records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and
   * sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardSkinSensitization.HazardListSkinSensitizationError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListSkinSensitization(
    request: HazardSkinSensitization.HazardListSkinSensitizationRequest = {},
    options?: RequestOptions,
  ): ApiPromise<SkinSensitizationListResponse, HazardSkinSensitization.HazardListSkinSensitizationError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/skin-sensitization"),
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
        success: { kind: "json", schema: skinSensitizationListResponseInternalSchema },
        errorFactory: HazardSkinSensitization.HazardListSkinSensitizationError,
      },
      options,
    );
  }

  /**
   * Search skin sensitization by indexed query parameters
   *
   * @remarks
   * Returns all skin sensitization records filtered by cichem_id. Results have no guaranteed order.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link HazardSkinSensitization.HazardSearchSkinSensitizationError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchSkinSensitization(
    request: HazardSkinSensitization.HazardSearchSkinSensitizationRequest,
    options?: RequestOptions,
  ): ApiPromise<
    SkinSensitizationSummarySearchResponse,
    HazardSkinSensitization.HazardSearchSkinSensitizationError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/skin-sensitization/search"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: skinSensitizationSummarySearchResponseSchema },
        errorFactory: HazardSkinSensitization.HazardSearchSkinSensitizationError,
      },
      options,
    );
  }

  /**
   * Search skin sensitization by cichem_id
   *
   * @remarks
   * Returns all skin sensitization records for one Chemical Insights Unique Chemical ID. Results
   * have no guaranteed order. Empty matches return data=[].
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchSkinSensitizationByCichemId(
    request: HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    SkinSensitizationSummarySearchResponse,
    HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/skin-sensitization/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: skinSensitizationSummarySearchResponseSchema },
        errorFactory: HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdError,
      },
      options,
    );
  }
}

export namespace HazardSkinSensitization {
  export type HazardBatchSearchSkinSensitizationByCichemIdRequest = {
    /** Batch lookup request by cichem_id values */
    body: SkinSensitizationByCichemIdBatchRequest;
  };

  export class HazardBatchSearchSkinSensitizationByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardBatchSearchSkinSensitizationByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListSkinSensitizationRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListSkinSensitizationRequestSchema: Schema<HazardListSkinSensitizationRequest> =
    s.lazySchema(() =>
      s.object<HazardListSkinSensitizationRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListSkinSensitizationError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListSkinSensitizationError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchSkinSensitizationRequest = {
    /** Chemical Insights Unique Chemical ID */
    cichemId: string;
  };

  export class HazardSearchSkinSensitizationError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchSkinSensitizationError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchSkinSensitizationByCichemIdRequest = {
    /** Chemical Insights Unique Chemical ID */
    cichemId: string;
  };

  export class HazardSearchSkinSensitizationByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchSkinSensitizationByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
