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
import { mediaResponseSchema, type MediaResponse } from "../models/media-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  sampleSummaryBatchRequestInternalSchema,
  type SampleSummaryBatchRequest,
} from "../models/sample-summary-batch-request.js";
import {
  sampleSummaryListResponseInternalSchema,
  type SampleSummaryListResponse,
} from "../models/sample-summary-list-response.js";
import {
  sampleSummaryProjectionSchema,
  type SampleSummaryProjection,
} from "../models/sample-summary-projection.js";
import {
  studyDetectionBatchRequestInternalSchema,
  type StudyDetectionBatchRequest,
} from "../models/study-detection-batch-request.js";
import {
  studyDetectionListResponseInternalSchema,
  type StudyDetectionListResponse,
} from "../models/study-detection-list-response.js";
import {
  studyDetectionProjectionSchema,
  type StudyDetectionProjection,
} from "../models/study-detection-projection.js";
import {
  sampleSummaryProjectionResponseSchema,
  type SampleSummaryProjectionResponse,
} from "../models/unions/sample-summary-projection-response.js";
import {
  studyDetectionProjectionResponseSchema,
  type StudyDetectionProjectionResponse,
} from "../models/unions/study-detection-projection-response.js";
import type { Servers } from "../servers.js";

/**
 * Environmental media samples, sample summaries and study detections.
 */
export class ExposureMedia {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search sample summaries by chemical IDs
   *
   * @remarks
   * Returns sample summaries for multiple chemical IDs. Supports projection selection via the
   * projection query parameter.
   *
   * @returns Successful response. Returns empty array when no results found.
   *
   * @throws {@link ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchSampleSummaryByCichemId(
    request: ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    SampleSummaryProjectionResponse[],
    ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/media/sample-summary/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => sampleSummaryProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: sampleSummaryBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => sampleSummaryProjectionResponseSchema)) },
        errorFactory: ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search study detections by chemical IDs
   *
   * @remarks
   * Returns study detection records for multiple chemical IDs. Supports projection selection via
   * the projection query parameter.
   *
   * @returns Successful response. Returns empty array when no results found.
   *
   * @throws {@link ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchStudyDetectionByCichemId(
    request: ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    StudyDetectionProjectionResponse[],
    ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/media/study-detections/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => studyDetectionProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: studyDetectionBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => studyDetectionProjectionResponseSchema)) },
        errorFactory: ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdError,
      },
      options,
    );
  }

  /**
   * Get distinct harmonized media by CICHEM ID
   *
   * @remarks
   * Returns distinct harmonized medium values for a specific CICHEM ID from sample summaries (with
   * detection_count > 0) and study detections.
   *
   * @returns List of distinct harmonized media for the specified CICHEM ID. Returns an empty array
   * if no data is found.
   *
   * @throws {@link ExposureMedia.ExposureGetMediaByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureGetMediaByCichemId(
    request: ExposureMedia.ExposureGetMediaByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<MediaResponse[], ExposureMedia.ExposureGetMediaByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/media/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => mediaResponseSchema)) },
        errorFactory: ExposureMedia.ExposureGetMediaByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search sample summaries by chemical ID
   *
   * @remarks
   * Returns sample summaries for the given chemical ID. Supports optional projection parameter to
   * control response detail level.
   *
   * @returns Successful response. Returns empty array when no results found.
   *
   * @throws {@link ExposureMedia.ExposureGetSampleSummaryByCichemIdError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureGetSampleSummaryByCichemId(
    request: ExposureMedia.ExposureGetSampleSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<SampleSummaryProjectionResponse[], ExposureMedia.ExposureGetSampleSummaryByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/media/sample-summary/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => sampleSummaryProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => sampleSummaryProjectionResponseSchema)) },
        errorFactory: ExposureMedia.ExposureGetSampleSummaryByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search study detections by chemical ID
   *
   * @remarks
   * Returns study detection records for the given chemical ID. Supports optional projection
   * parameter to control response detail level.
   *
   * @returns Successful response. Returns empty array when no results found.
   *
   * @throws {@link ExposureMedia.ExposureGetStudyDetectionByCichemIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureGetStudyDetectionByCichemId(
    request: ExposureMedia.ExposureGetStudyDetectionByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<StudyDetectionProjectionResponse[], ExposureMedia.ExposureGetStudyDetectionByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/media/study-detections/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => studyDetectionProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => studyDetectionProjectionResponseSchema)) },
        errorFactory: ExposureMedia.ExposureGetStudyDetectionByCichemIdError,
      },
      options,
    );
  }

  /**
   * Get all distinct harmonized media
   *
   * @remarks
   * Returns all distinct harmonized medium values from sample summaries (with detection_count > 0)
   * and study detections.
   *
   * @returns List of distinct harmonized media. Returns an empty array if no data is found.
   *
   * @throws {@link ExposureMedia.ExposureListMediaError} when the API answers with an error status
   * — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListMedia(
    options?: RequestOptions,
  ): ApiPromise<MediaResponse[], ExposureMedia.ExposureListMediaError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/media"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => mediaResponseSchema)) },
        errorFactory: ExposureMedia.ExposureListMediaError,
      },
      options,
    );
  }

  /**
   * List sample summaries
   *
   * @remarks
   * Returns full sample summaries records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and
   * sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureMedia.ExposureListSampleSummaryError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListSampleSummary(
    request: ExposureMedia.ExposureListSampleSummaryRequest = {},
    options?: RequestOptions,
  ): ApiPromise<SampleSummaryListResponse, ExposureMedia.ExposureListSampleSummaryError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/media/sample-summary"),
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
        success: { kind: "json", schema: sampleSummaryListResponseInternalSchema },
        errorFactory: ExposureMedia.ExposureListSampleSummaryError,
      },
      options,
    );
  }

  /**
   * List study detections
   *
   * @remarks
   * Returns full study detections records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and
   * sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureMedia.ExposureListStudyDetectionError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListStudyDetection(
    request: ExposureMedia.ExposureListStudyDetectionRequest = {},
    options?: RequestOptions,
  ): ApiPromise<StudyDetectionListResponse, ExposureMedia.ExposureListStudyDetectionError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/media/study-detections"),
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
        success: { kind: "json", schema: studyDetectionListResponseInternalSchema },
        errorFactory: ExposureMedia.ExposureListStudyDetectionError,
      },
      options,
    );
  }
}

export namespace ExposureMedia {
  export type ExposureBatchSearchSampleSummaryByCichemIdRequest = {
    /**
     * Case-insensitive response projection. Allowed values:
     * - detail (default): full dataset with all available fields
     * - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by source
     *   and medium
     */
    projection?: SampleSummaryProjection;
    /** Batch request with chemical IDs */
    body: SampleSummaryBatchRequest;
  };

  export class ExposureBatchSearchSampleSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchSampleSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureBatchSearchStudyDetectionByCichemIdRequest = {
    /**
     * Case-insensitive response projection. Allowed values:
     * - detail (default): full projection with all available fields
     * - cipher-grp-pop-by-source: aggregated study counts by source and medium
     * - cipher-grp-pop-by-country: aggregated study counts by country and medium
     */
    projection?: StudyDetectionProjection;
    /** Batch request with chemical IDs */
    body: StudyDetectionBatchRequest;
  };

  export class ExposureBatchSearchStudyDetectionByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchStudyDetectionByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureGetMediaByCichemIdRequest = {
    /** CICHEM identifier */
    cichemId: string;
  };

  export class ExposureGetMediaByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureGetMediaByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureGetSampleSummaryByCichemIdRequest = {
    /** Chemical identifier */
    cichemId: string;
    /**
     * Case-insensitive response projection. Allowed values:
     * - detail (default): full dataset with all available fields
     * - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by source
     *   and medium
     */
    projection?: SampleSummaryProjection;
  };

  export class ExposureGetSampleSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureGetSampleSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureGetStudyDetectionByCichemIdRequest = {
    /** Chemical identifier */
    cichemId: string;
    /**
     * Case-insensitive response projection. Allowed values:
     * - detail (default): full projection with all available fields
     * - cipher-grp-pop-by-source: aggregated study counts by source and medium
     * - cipher-grp-pop-by-country: aggregated study counts by country and medium
     */
    projection?: StudyDetectionProjection;
  };

  export class ExposureGetStudyDetectionByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureGetStudyDetectionByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export class ExposureListMediaError extends ApiError {
    declare readonly payload: Declared<"problemDetail", ProblemDetail> | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListMediaError> = [
      { on: 500, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListSampleSummaryRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListSampleSummaryRequestSchema: Schema<ExposureListSampleSummaryRequest> =
    s.lazySchema(() =>
      s.object<ExposureListSampleSummaryRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListSampleSummaryError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListSampleSummaryError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListStudyDetectionRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListStudyDetectionRequestSchema: Schema<ExposureListStudyDetectionRequest> =
    s.lazySchema(() =>
      s.object<ExposureListStudyDetectionRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListStudyDetectionError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListStudyDetectionError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
