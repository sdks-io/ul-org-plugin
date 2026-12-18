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
  htppCategoryBatchRequestInternalSchema,
  type HtppCategoryBatchRequest,
} from "../models/htpp-category-batch-request.js";
import {
  htppCategoryListResponseInternalSchema,
  type HtppCategoryListResponse,
} from "../models/htpp-category-list-response.js";
import { htppCategoryResponseSchema, type HtppCategoryResponse } from "../models/htpp-category-response.js";
import {
  htppFeatureBatchRequestInternalSchema,
  type HtppFeatureBatchRequest,
} from "../models/htpp-feature-batch-request.js";
import {
  htppFeatureListResponseInternalSchema,
  type HtppFeatureListResponse,
} from "../models/htpp-feature-list-response.js";
import {
  htppFeatureProjectionSchema,
  type HtppFeatureProjection,
} from "../models/htpp-feature-projection.js";
import {
  htppPodBatchRequestInternalSchema,
  type HtppPodBatchRequest,
} from "../models/htpp-pod-batch-request.js";
import {
  htppPodListResponseInternalSchema,
  type HtppPodListResponse,
} from "../models/htpp-pod-list-response.js";
import { htppPodProjectionSchema, type HtppPodProjection } from "../models/htpp-pod-projection.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  htppFeatureProjectionResponseSchema,
  type HtppFeatureProjectionResponse,
} from "../models/unions/htpp-feature-projection-response.js";
import {
  htppPodProjectionResponseSchema,
  type HtppPodProjectionResponse,
} from "../models/unions/htpp-pod-projection-response.js";
import type { Servers } from "../servers.js";

/**
 * High-throughput phenotypic profiling (HTPP) category, feature and POD summaries.
 */
export class HazardHtpp {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search HTPP category by cichem_id
   *
   * @remarks
   * Returns HTPP category records for a batch of Chemical Insights Unique Chemical IDs.
   *
   * @returns List of HTPP category records
   *
   * @throws {@link HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardBatchSearchHtppCategoryByCichemId(
    request: HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<HtppCategoryResponse[], HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/hazard/profiling/htpp/category/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: htppCategoryBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => htppCategoryResponseSchema)) },
        errorFactory: HazardHtpp.HazardBatchSearchHtppCategoryByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search HTPP feature by cichem_id
   *
   * @remarks
   * Returns HTPP feature records for a batch of Chemical Insights Unique Chemical IDs. Supported
   * projections: detail (default), cipher-htpp-feature.
   *
   * @returns List of HTPP feature records
   *
   * @throws {@link HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardBatchSearchHtppFeatureByCichemId(
    request: HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<HtppFeatureProjectionResponse[], HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/hazard/profiling/htpp/feature/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => htppFeatureProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: htppFeatureBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => htppFeatureProjectionResponseSchema)) },
        errorFactory: HazardHtpp.HazardBatchSearchHtppFeatureByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search HTPP POD by cichem_id
   *
   * @remarks
   * Returns HTPP POD records for a batch of Chemical Insights Unique Chemical IDs. Supported
   * projections: detail (default), cipher-pod.
   *
   * @returns List of HTPP POD records
   *
   * @throws {@link HazardHtpp.HazardBatchSearchHtppPodByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardBatchSearchHtppPodByCichemId(
    request: HazardHtpp.HazardBatchSearchHtppPodByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<HtppPodProjectionResponse[], HazardHtpp.HazardBatchSearchHtppPodByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/hazard/profiling/htpp/pod/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => htppPodProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: htppPodBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => htppPodProjectionResponseSchema)) },
        errorFactory: HazardHtpp.HazardBatchSearchHtppPodByCichemIdError,
      },
      options,
    );
  }

  /**
   * List HTPP category records
   *
   * @remarks
   * Returns full HTPP category records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size,
   * sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardHtpp.HazardListHtppCategoryError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListHtppCategory(
    request: HazardHtpp.HazardListHtppCategoryRequest = {},
    options?: RequestOptions,
  ): ApiPromise<HtppCategoryListResponse, HazardHtpp.HazardListHtppCategoryError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/profiling/htpp/category"),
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
        success: { kind: "json", schema: htppCategoryListResponseInternalSchema },
        errorFactory: HazardHtpp.HazardListHtppCategoryError,
      },
      options,
    );
  }

  /**
   * List HTPP feature records
   *
   * @remarks
   * Returns full HTPP feature records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size,
   * sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardHtpp.HazardListHtppFeatureError} when the API answers with an error status
   * — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListHtppFeature(
    request: HazardHtpp.HazardListHtppFeatureRequest = {},
    options?: RequestOptions,
  ): ApiPromise<HtppFeatureListResponse, HazardHtpp.HazardListHtppFeatureError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/profiling/htpp/feature"),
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
        success: { kind: "json", schema: htppFeatureListResponseInternalSchema },
        errorFactory: HazardHtpp.HazardListHtppFeatureError,
      },
      options,
    );
  }

  /**
   * List HTPP POD records
   *
   * @remarks
   * Returns full HTPP POD records ordered by cichem_id and id. total is the page size. Traversal is
   * not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
   * projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardHtpp.HazardListHtppPodError} when the API answers with an error status —
   * narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListHtppPod(
    request: HazardHtpp.HazardListHtppPodRequest = {},
    options?: RequestOptions,
  ): ApiPromise<HtppPodListResponse, HazardHtpp.HazardListHtppPodError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/profiling/htpp/pod"),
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
        success: { kind: "json", schema: htppPodListResponseInternalSchema },
        errorFactory: HazardHtpp.HazardListHtppPodError,
      },
      options,
    );
  }

  /**
   * Search HTPP category by cichem_id
   *
   * @remarks
   * Returns HTPP category records for one Chemical Insights Unique Chemical ID. Empty matches
   * return empty list.
   *
   * @returns List of HTPP category records
   *
   * @throws {@link HazardHtpp.HazardSearchHtppCategoryByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchHtppCategoryByCichemId(
    request: HazardHtpp.HazardSearchHtppCategoryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<HtppCategoryResponse[], HazardHtpp.HazardSearchHtppCategoryByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/profiling/htpp/category/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => htppCategoryResponseSchema)) },
        errorFactory: HazardHtpp.HazardSearchHtppCategoryByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search HTPP feature by cichem_id
   *
   * @remarks
   * Returns HTPP feature records for one Chemical Insights Unique Chemical ID. Empty matches return
   * empty list.
   *
   * @returns List of HTPP feature records
   *
   * @throws {@link HazardHtpp.HazardSearchHtppFeatureByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchHtppFeatureByCichemId(
    request: HazardHtpp.HazardSearchHtppFeatureByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<HtppFeatureProjectionResponse[], HazardHtpp.HazardSearchHtppFeatureByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/profiling/htpp/feature/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => htppFeatureProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => htppFeatureProjectionResponseSchema)) },
        errorFactory: HazardHtpp.HazardSearchHtppFeatureByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search HTPP POD by cichem_id
   *
   * @remarks
   * Returns HTPP POD records for one Chemical Insights Unique Chemical ID. Empty matches return
   * empty list.
   *
   * @returns List of HTPP POD records
   *
   * @throws {@link HazardHtpp.HazardSearchHtppPodByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchHtppPodByCichemId(
    request: HazardHtpp.HazardSearchHtppPodByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<HtppPodProjectionResponse[], HazardHtpp.HazardSearchHtppPodByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/profiling/htpp/pod/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => htppPodProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => htppPodProjectionResponseSchema)) },
        errorFactory: HazardHtpp.HazardSearchHtppPodByCichemIdError,
      },
      options,
    );
  }
}

export namespace HazardHtpp {
  export type HazardBatchSearchHtppCategoryByCichemIdRequest = {
    /** Batch lookup request by cichem_id values */
    body: HtppCategoryBatchRequest;
  };

  export class HazardBatchSearchHtppCategoryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardBatchSearchHtppCategoryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardBatchSearchHtppFeatureByCichemIdRequest = {
    /**
     * Response projection. Allowed values: detail (default) or cipher-htpp-feature. The uppercase
     * enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: HtppFeatureProjection;
    /** Batch lookup request by cichem_id values */
    body: HtppFeatureBatchRequest;
  };

  export class HazardBatchSearchHtppFeatureByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardBatchSearchHtppFeatureByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardBatchSearchHtppPodByCichemIdRequest = {
    /**
     * Response projection. Allowed values: detail (default) or cipher-pod. The uppercase enum name
     * CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: HtppPodProjection;
    /** Batch lookup request by cichem_id values */
    body: HtppPodBatchRequest;
  };

  export class HazardBatchSearchHtppPodByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardBatchSearchHtppPodByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListHtppCategoryRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListHtppCategoryRequestSchema: Schema<HazardListHtppCategoryRequest> = s.lazySchema(() =>
    s.object<HazardListHtppCategoryRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class HazardListHtppCategoryError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListHtppCategoryError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListHtppFeatureRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListHtppFeatureRequestSchema: Schema<HazardListHtppFeatureRequest> = s.lazySchema(() =>
    s.object<HazardListHtppFeatureRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class HazardListHtppFeatureError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListHtppFeatureError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListHtppPodRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListHtppPodRequestSchema: Schema<HazardListHtppPodRequest> = s.lazySchema(() =>
    s.object<HazardListHtppPodRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class HazardListHtppPodError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListHtppPodError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchHtppCategoryByCichemIdRequest = {
    /** Chemical Insights Unique Chemical ID */
    cichemId: string;
  };

  export class HazardSearchHtppCategoryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchHtppCategoryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchHtppFeatureByCichemIdRequest = {
    /** Chemical Insights Unique Chemical ID */
    cichemId: string;
    /**
     * Response projection: detail (default) or cipher-htpp-feature. The uppercase enum name
     * CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: HtppFeatureProjection;
  };

  export class HazardSearchHtppFeatureByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchHtppFeatureByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchHtppPodByCichemIdRequest = {
    /** Chemical Insights Unique Chemical ID */
    cichemId: string;
    /**
     * Response projection: detail (default) or cipher-pod. The uppercase enum name
     * CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: HtppPodProjection;
  };

  export class HazardSearchHtppPodByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchHtppPodByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
