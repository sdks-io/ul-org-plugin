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
  intakeInferenceBatchRequestInternalSchema,
  type IntakeInferenceBatchRequest,
} from "../models/intake-inference-batch-request.js";
import {
  intakeInferenceFullResponseSchema,
  type IntakeInferenceFullResponse,
} from "../models/intake-inference-full-response.js";
import {
  intakeInferenceListResponseInternalSchema,
  type IntakeInferenceListResponse,
} from "../models/intake-inference-list-response.js";
import {
  intakePathwayBatchRequestInternalSchema,
  type IntakePathwayBatchRequest,
} from "../models/intake-pathway-batch-request.js";
import {
  intakePathwayFullSearchResponseSchema,
  type IntakePathwayFullSearchResponse,
} from "../models/intake-pathway-full-search-response.js";
import {
  intakePathwayListResponseInternalSchema,
  type IntakePathwayListResponse,
} from "../models/intake-pathway-list-response.js";
import {
  intakePredictionBatchRequestInternalSchema,
  type IntakePredictionBatchRequest,
} from "../models/intake-prediction-batch-request.js";
import {
  intakePredictionListProjectionSchema,
  type IntakePredictionListProjection,
} from "../models/intake-prediction-list-projection.js";
import {
  intakePredictionLookupProjectionSchema,
  type IntakePredictionLookupProjection,
} from "../models/intake-prediction-lookup-projection.js";
import {
  intakeSummaryListResponseInternalSchema,
  type IntakeSummaryListResponse,
} from "../models/intake-summary-list-response.js";
import {
  intakeSummaryResponseSchema,
  type IntakeSummaryResponse,
} from "../models/intake-summary-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  exposureIntakePredictionsResponseInternalSchema,
  type ExposureIntakePredictionsResponse,
} from "../models/unions/exposure-intake-predictions-response.js";
import {
  intakePredictionLookupProjectionResponseSchema,
  type IntakePredictionLookupProjectionResponse,
} from "../models/unions/intake-prediction-lookup-projection-response.js";
import type { Servers } from "../servers.js";

/**
 * Intake data: exposure pathways, biomonitoring-inferred exposures, SEEM predictions and summaries.
 */
export class ExposureIntake {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Find exposure inferences by list of CiChem IDs
   *
   * @remarks
   * Returns exposure inference records for a batch of Chemical Insights Chemical Identifiers.
   *
   * @returns Search results. Returns 200 with an empty array if no records exist for the requested
   * CiChem IDs.
   *
   * @throws {@link ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchIntakeInferenceByCichemId(
    request: ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    IntakeInferenceFullResponse[],
    ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/intake/inferences/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: intakeInferenceBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => intakeInferenceFullResponseSchema)) },
        errorFactory: ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search exposure pathways by cichem_id
   *
   * @remarks
   * Returns exposure pathway records for a batch of Chemical Insights Chemical Identifiers.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchIntakePathwayByCichemId(
    request: ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    IntakePathwayFullSearchResponse,
    ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/intake/pathways/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: intakePathwayBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: intakePathwayFullSearchResponseSchema },
        errorFactory: ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdError,
      },
      options,
    );
  }

  /**
   * Find exposure predictions by list of CiChem IDs
   *
   * @remarks
   * Returns exposure prediction records for a batch of Chemical Insights Chemical Identifiers.
   * Supports the detail (default) and seem3-consensus-path-tiles projections.
   *
   * @returns Search results. Returns 200 with an empty array if no records exist for the requested
   * CiChem IDs.
   *
   * @throws {@link ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchIntakePredictionByCichemId(
    request: ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    IntakePredictionLookupProjectionResponse[],
    ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/intake/predictions/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => intakePredictionLookupProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: intakePredictionBatchRequestInternalSchema },
      },
      {
        success: {
          kind: "json",
          schema: s.array(s.lazy(() => intakePredictionLookupProjectionResponseSchema)),
        },
        errorFactory: ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdError,
      },
      options,
    );
  }

  /**
   * List exposure inferences
   *
   * @remarks
   * Returns full records using keyset pagination ordered by cichem_id and id ascending. total is
   * the number of records in this page, not the dataset count. Pass the nextCursor from the
   * preceding response; null means there are no more results. Traversal is not a snapshot;
   * concurrent changes can cause omissions or repeats. page, size and sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureIntake.ExposureListIntakeInferenceError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListIntakeInference(
    request: ExposureIntake.ExposureListIntakeInferenceRequest = {},
    options?: RequestOptions,
  ): ApiPromise<IntakeInferenceListResponse, ExposureIntake.ExposureListIntakeInferenceError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/intake/inferences"),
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
        success: { kind: "json", schema: intakeInferenceListResponseInternalSchema },
        errorFactory: ExposureIntake.ExposureListIntakeInferenceError,
      },
      options,
    );
  }

  /**
   * List exposure pathways
   *
   * @remarks
   * Returns full records using keyset pagination ordered by cichem_id and id ascending. total is
   * the number of records in this page, not the dataset count. Pass the nextCursor from the
   * preceding response; null means there are no more results. Traversal is not a snapshot;
   * concurrent changes can cause omissions or repeats. page, size and sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureIntake.ExposureListIntakePathwayError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListIntakePathway(
    request: ExposureIntake.ExposureListIntakePathwayRequest = {},
    options?: RequestOptions,
  ): ApiPromise<IntakePathwayListResponse, ExposureIntake.ExposureListIntakePathwayError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/intake/pathways"),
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
        success: { kind: "json", schema: intakePathwayListResponseInternalSchema },
        errorFactory: ExposureIntake.ExposureListIntakePathwayError,
      },
      options,
    );
  }

  /**
   * List exposure predictions
   *
   * @remarks
   * Without a projection, returns full exposure prediction records using keyset pagination ordered
   * by cichem_id and id ascending. total is the number of records in this page, not the dataset
   * count. Pass the nextCursor from the preceding response; null means there are no more results.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and
   * sort are not supported. The seem3-consensus-histo projection returns all SEEM3-Consensus rows
   * as a plain array, preserving duplicates and nulls without guaranteed ordering; limit and
   * nextCursor are ignored.
   *
   * @returns Without projection: wrapper with data, page-local total, suggestions, limit, and
   * nullable nextCursor. seem3-consensus-histo: plain array of cichemId and p50 pairs.
   *
   * @throws {@link ExposureIntake.ExposureListIntakePredictionError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListIntakePrediction(
    request: ExposureIntake.ExposureListIntakePredictionRequest = {},
    options?: RequestOptions,
  ): ApiPromise<ExposureIntakePredictionsResponse, ExposureIntake.ExposureListIntakePredictionError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/intake/predictions"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => intakePredictionListProjectionSchema)),
          },
          { name: "limit", value: request.limit, schema: s.defaulted(s.int(), 1000) },
          { name: "nextCursor", value: request.nextCursor, schema: s.optional(s.string()) },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: exposureIntakePredictionsResponseInternalSchema },
        errorFactory: ExposureIntake.ExposureListIntakePredictionError,
      },
      options,
    );
  }

  /**
   * List exposure-intake summaries
   *
   * @remarks
   * Returns exposure-intake summary rows (SEEM3-Consensus predictions for the Total demographic
   * joined with Total inferences) using keyset pagination ordered by cichem_id and prediction id
   * ascending. total is the number of records in this page, not the dataset count. Pass the
   * nextCursor from the preceding response; null means there are no more results. Traversal is not
   * a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not
   * supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureIntake.ExposureListIntakeSummaryError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListIntakeSummary(
    request: ExposureIntake.ExposureListIntakeSummaryRequest = {},
    options?: RequestOptions,
  ): ApiPromise<IntakeSummaryListResponse, ExposureIntake.ExposureListIntakeSummaryError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/intake/summary"),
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
        success: { kind: "json", schema: intakeSummaryListResponseInternalSchema },
        errorFactory: ExposureIntake.ExposureListIntakeSummaryError,
      },
      options,
    );
  }

  /**
   * Find exposure inferences by CiChem ID
   *
   * @remarks
   * Returns exposure inference records for a given Chemical Insights Chemical Identifier.
   *
   * @returns Search results. Returns 200 with an empty array if no records exist for the CiChem ID.
   *
   * @throws {@link ExposureIntake.ExposureSearchIntakeInferenceByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchIntakeInferenceByCichemId(
    request: ExposureIntake.ExposureSearchIntakeInferenceByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<IntakeInferenceFullResponse[], ExposureIntake.ExposureSearchIntakeInferenceByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/intake/inferences/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => intakeInferenceFullResponseSchema)) },
        errorFactory: ExposureIntake.ExposureSearchIntakeInferenceByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search exposure pathways by CiChem ID
   *
   * @remarks
   * Returns predicted exposure pathway probabilities for a given Chemical Insights Chemical
   * Identifier.
   *
   * @returns Search results. Returns an object with data, total, and suggestions. Empty matches
   * return data=[].
   *
   * @throws {@link ExposureIntake.ExposureSearchIntakePathwayByCichemIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchIntakePathwayByCichemId(
    request: ExposureIntake.ExposureSearchIntakePathwayByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<IntakePathwayFullSearchResponse, ExposureIntake.ExposureSearchIntakePathwayByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/intake/pathways/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: intakePathwayFullSearchResponseSchema },
        errorFactory: ExposureIntake.ExposureSearchIntakePathwayByCichemIdError,
      },
      options,
    );
  }

  /**
   * Find exposure predictions by CiChem ID
   *
   * @remarks
   * Returns exposure prediction records for a given Chemical Insights Chemical Identifier. The
   * seem3-consensus-path-tiles projection returns predicted exposure pathway probabilities from the
   * SEEM framework, rounded to two decimal places, left-joined with SEEM3-Consensus predictions for
   * inSeemAd. Pathways without a consensus prediction retain a null inSeemAd. Multiple consensus
   * matches produce multiple rows; ordering is unspecified.
   *
   * @returns Search results. Returns 200 with an empty array if no records exist for the CiChem ID.
   *
   * @throws {@link ExposureIntake.ExposureSearchIntakePredictionByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchIntakePredictionByCichemId(
    request: ExposureIntake.ExposureSearchIntakePredictionByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    IntakePredictionLookupProjectionResponse[],
    ExposureIntake.ExposureSearchIntakePredictionByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/intake/predictions/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => intakePredictionLookupProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: {
          kind: "json",
          schema: s.array(s.lazy(() => intakePredictionLookupProjectionResponseSchema)),
        },
        errorFactory: ExposureIntake.ExposureSearchIntakePredictionByCichemIdError,
      },
      options,
    );
  }

  /**
   * Get exposure-intake summary by CIChem ID
   *
   * @remarks
   * Returns exposure-intake data for a given Chemical Insights Registry of Chemicals Identifier.
   * The data combines exposure predictions with exposure inferences for the Total demographic using
   * the SEEM3-Consensus method.
   *
   * The response includes:
   * - Percentile and rank values from both inference and prediction data
   * - 50th percentile (p50) exposure values from both sources
   * - Chemical identifier, method, and demographic information
   *
   * Returns an empty list if no data is found for the given CIChem ID.
   *
   * @returns Exposure intake data. Returns 200 with an array of results (may be empty if no data
   * found).
   *
   * @throws {@link ExposureIntake.ExposureSearchIntakeSummaryByCichemIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchIntakeSummaryByCichemId(
    request: ExposureIntake.ExposureSearchIntakeSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<IntakeSummaryResponse[], ExposureIntake.ExposureSearchIntakeSummaryByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/intake/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => intakeSummaryResponseSchema)) },
        errorFactory: ExposureIntake.ExposureSearchIntakeSummaryByCichemIdError,
      },
      options,
    );
  }
}

export namespace ExposureIntake {
  export type ExposureBatchSearchIntakeInferenceByCichemIdRequest = {
    /** Batch lookup request body containing one or more CiChem IDs */
    body: IntakeInferenceBatchRequest;
  };

  export class ExposureBatchSearchIntakeInferenceByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchIntakeInferenceByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureBatchSearchIntakePathwayByCichemIdRequest = {
    /** Batch lookup request by cichem_id values */
    body: IntakePathwayBatchRequest;
  };

  export class ExposureBatchSearchIntakePathwayByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchIntakePathwayByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureBatchSearchIntakePredictionByCichemIdRequest = {
    /**
     * Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary,
     * probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd for every
     * requested CiChem ID. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also
     * accepted. A whitespace-only projection defaults to detail.
     */
    projection?: IntakePredictionLookupProjection;
    /** Batch lookup request body containing one or more CiChem IDs */
    body: IntakePredictionBatchRequest;
  };

  export class ExposureBatchSearchIntakePredictionByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchIntakePredictionByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListIntakeInferenceRequest = {
    /** Maximum records per page (1-10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListIntakeInferenceRequestSchema: Schema<ExposureListIntakeInferenceRequest> =
    s.lazySchema(() =>
      s.object<ExposureListIntakeInferenceRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListIntakeInferenceError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListIntakeInferenceError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListIntakePathwayRequest = {
    /** Maximum records per page (1-10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListIntakePathwayRequestSchema: Schema<ExposureListIntakePathwayRequest> =
    s.lazySchema(() =>
      s.object<ExposureListIntakePathwayRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListIntakePathwayError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListIntakePathwayError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListIntakePredictionRequest = {
    /**
     * Optional response projection. Allowed value: seem3-consensus-histo; Uppercase enum names such
     * as SEEM3_CONSENSUS_HISTO are also accepted. Omit for the paginated full list.
     */
    projection?: IntakePredictionListProjection;
    /**
     * Maximum records per page (1-10000; default 1000). Ignored for seem3-consensus-histo.
     *
     * @default 1000
     */
    limit?: number;
    /** Opaque cursor returned by the preceding page. Ignored for seem3-consensus-histo. */
    nextCursor?: string;
  };

  export const exposureListIntakePredictionRequestSchema: Schema<ExposureListIntakePredictionRequest> =
    s.lazySchema(() =>
      s.object<ExposureListIntakePredictionRequest>({
        projection: s.optional(s.lazy(() => intakePredictionListProjectionSchema)),
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListIntakePredictionError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListIntakePredictionError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListIntakeSummaryRequest = {
    /** Maximum records per page (1-10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListIntakeSummaryRequestSchema: Schema<ExposureListIntakeSummaryRequest> =
    s.lazySchema(() =>
      s.object<ExposureListIntakeSummaryRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListIntakeSummaryError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListIntakeSummaryError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchIntakeInferenceByCichemIdRequest = {
    /** Chemical Insights Chemical Identifier */
    cichemId: string;
  };

  export class ExposureSearchIntakeInferenceByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchIntakeInferenceByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchIntakePathwayByCichemIdRequest = {
    /** Chemical Insights Chemical Identifier */
    cichemId: string;
  };

  export class ExposureSearchIntakePathwayByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchIntakePathwayByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchIntakePredictionByCichemIdRequest = {
    /** Chemical Insights Chemical Identifier */
    cichemId: string;
    /**
     * Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary,
     * probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd as a
     * plain array; returns [] if no pathways exist. Uppercase enum names DETAIL and
     * SEEM3_CONSENSUS_PATH_TILES are also accepted. A whitespace-only projection defaults to
     * detail.
     */
    projection?: IntakePredictionLookupProjection;
  };

  export class ExposureSearchIntakePredictionByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchIntakePredictionByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchIntakeSummaryByCichemIdRequest = {
    /** Chemical Insights Registry of Chemicals Identifier */
    cichemId: string;
  };

  export class ExposureSearchIntakeSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchIntakeSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
