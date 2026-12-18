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
  assessmentBatchByCichemIdRequestInternalSchema,
  type AssessmentBatchByCichemIdRequest,
} from "../models/assessment-batch-by-cichem-id-request.js";
import {
  assessmentListResponseInternalSchema,
  type AssessmentListResponse,
} from "../models/assessment-list-response.js";
import { assessmentProjectionSchema, type AssessmentProjection } from "../models/assessment-projection.js";
import {
  carcinogenicClassificationBatchByCichemIdRequestInternalSchema,
  type CarcinogenicClassificationBatchByCichemIdRequest,
} from "../models/carcinogenic-classification-batch-by-cichem-id-request.js";
import {
  carcinogenicClassificationListResponseInternalSchema,
  type CarcinogenicClassificationListResponse,
} from "../models/carcinogenic-classification-list-response.js";
import {
  carcinogenicClassificationSearchResponseSchema,
  type CarcinogenicClassificationSearchResponse,
} from "../models/carcinogenic-classification-search-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  assessmentProjectionResponseSchema,
  type AssessmentProjectionResponse,
} from "../models/unions/assessment-projection-response.js";
import type { Servers } from "../servers.js";

/**
 * Hazard assessments, including carcinogenic classification.
 */
export class HazardAssessments {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search assessments by cichem_id
   *
   * @remarks
   * Returns assessments for a batch of Chemical Insights Unique Chemical IDs.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link HazardAssessments.HazardBatchSearchAssessmentByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardBatchSearchAssessmentByCichemId(
    request: HazardAssessments.HazardBatchSearchAssessmentByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<AssessmentProjectionResponse, HazardAssessments.HazardBatchSearchAssessmentByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/hazard/assessments/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => assessmentProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: assessmentBatchByCichemIdRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: assessmentProjectionResponseSchema },
        errorFactory: HazardAssessments.HazardBatchSearchAssessmentByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search carcinogenic classification by cichem_id
   *
   * @remarks
   * Returns carcinogenic classification records for a batch of Chemical Insights Unique Chemical
   * IDs.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdError}
   * when the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardBatchSearchCarcinogenicClassificationByCichemId(
    request: HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    CarcinogenicClassificationSearchResponse,
    HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/hazard/carcinogenic-classifications/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: {
          kind: "json",
          value: request.body,
          schema: carcinogenicClassificationBatchByCichemIdRequestInternalSchema,
        },
      },
      {
        success: { kind: "json", schema: carcinogenicClassificationSearchResponseSchema },
        errorFactory: HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdError,
      },
      options,
    );
  }

  /**
   * List assessments
   *
   * @remarks
   * Returns full assessment records ordered by cichem_id and id. total is the page size. Traversal
   * is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are
   * not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssessments.HazardListAssessmentError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListAssessment(
    request: HazardAssessments.HazardListAssessmentRequest = {},
    options?: RequestOptions,
  ): ApiPromise<AssessmentListResponse, HazardAssessments.HazardListAssessmentError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/assessments"),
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
        success: { kind: "json", schema: assessmentListResponseInternalSchema },
        errorFactory: HazardAssessments.HazardListAssessmentError,
      },
      options,
    );
  }

  /**
   * List carcinogenic classifications
   *
   * @remarks
   * Returns carcinogenic classification records ordered by cichem_id and id. total is the page
   * size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page,
   * size and sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssessments.HazardListCarcinogenicClassificationError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListCarcinogenicClassification(
    request: HazardAssessments.HazardListCarcinogenicClassificationRequest = {},
    options?: RequestOptions,
  ): ApiPromise<
    CarcinogenicClassificationListResponse,
    HazardAssessments.HazardListCarcinogenicClassificationError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/carcinogenic-classifications"),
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
        success: { kind: "json", schema: carcinogenicClassificationListResponseInternalSchema },
        errorFactory: HazardAssessments.HazardListCarcinogenicClassificationError,
      },
      options,
    );
  }

  /**
   * Search assessments by cichem_id
   *
   * @remarks
   * Returns hazard assessment records for a single Chemical Insights Unique Chemical ID. Empty
   * matches return data=[].
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link HazardAssessments.HazardSearchAssessmentByCichemIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchAssessmentByCichemId(
    request: HazardAssessments.HazardSearchAssessmentByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<AssessmentProjectionResponse, HazardAssessments.HazardSearchAssessmentByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/assessments/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => assessmentProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: assessmentProjectionResponseSchema },
        errorFactory: HazardAssessments.HazardSearchAssessmentByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search carcinogenic classification by cichem_id
   *
   * @remarks
   * Returns carcinogenic classification records for one Chemical Insights Unique Chemical ID. Empty
   * matches return data=[].
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdError} when
   * the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchCarcinogenicClassificationByCichemId(
    request: HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    CarcinogenicClassificationSearchResponse,
    HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/carcinogenic-classifications/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: carcinogenicClassificationSearchResponseSchema },
        errorFactory: HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdError,
      },
      options,
    );
  }
}

export namespace HazardAssessments {
  export type HazardBatchSearchAssessmentByCichemIdRequest = {
    /**
     * Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
     * noncancer-assessments, assessments-cancer-potency. The uppercase enum names are also
     * accepted, including surrounding whitespace.
     */
    projection?: AssessmentProjection;
    /** Batch lookup request by cichem_id values */
    body: AssessmentBatchByCichemIdRequest;
  };

  export class HazardBatchSearchAssessmentByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardBatchSearchAssessmentByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardBatchSearchCarcinogenicClassificationByCichemIdRequest = {
    /** Batch lookup request by cichem_id values */
    body: CarcinogenicClassificationBatchByCichemIdRequest;
  };

  export class HazardBatchSearchCarcinogenicClassificationByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardBatchSearchCarcinogenicClassificationByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListAssessmentRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListAssessmentRequestSchema: Schema<HazardListAssessmentRequest> = s.lazySchema(() =>
    s.object<HazardListAssessmentRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class HazardListAssessmentError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListAssessmentError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListCarcinogenicClassificationRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListCarcinogenicClassificationRequestSchema: Schema<HazardListCarcinogenicClassificationRequest> =
    s.lazySchema(() =>
      s.object<HazardListCarcinogenicClassificationRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListCarcinogenicClassificationError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListCarcinogenicClassificationError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchAssessmentByCichemIdRequest = {
    /** Chemical Insights Unique Chemical ID */
    cichemId: string;
    /**
     * Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
     * noncancer-assessments, assessments-cancer-potency. The uppercase enum names
     * CIPHER_EXEC_SUMMARY, NONCANCER_ASSESSMENTS, and ASSESSMENTS_CANCER_POTENCY are also accepted
     * for this query parameter, including surrounding whitespace.
     */
    projection?: AssessmentProjection;
  };

  export class HazardSearchAssessmentByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchAssessmentByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchCarcinogenicClassificationByCichemIdRequest = {
    /** Chemical Insights Unique Chemical ID */
    cichemId: string;
  };

  export class HazardSearchCarcinogenicClassificationByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchCarcinogenicClassificationByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
