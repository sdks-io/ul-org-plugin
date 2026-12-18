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
  httrPodBatchRequestInternalSchema,
  type HttrPodBatchRequest,
} from "../models/httr-pod-batch-request.js";
import {
  httrPodListResponseInternalSchema,
  type HttrPodListResponse,
} from "../models/httr-pod-list-response.js";
import { httrPodProjectionSchema, type HttrPodProjection } from "../models/httr-pod-projection.js";
import {
  httrSignatureBatchRequestInternalSchema,
  type HttrSignatureBatchRequest,
} from "../models/httr-signature-batch-request.js";
import {
  httrSignatureListResponseInternalSchema,
  type HttrSignatureListResponse,
} from "../models/httr-signature-list-response.js";
import {
  httrSignatureProjectionSchema,
  type HttrSignatureProjection,
} from "../models/httr-signature-projection.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  httrPodProjectionResponseSchema,
  type HttrPodProjectionResponse,
} from "../models/unions/httr-pod-projection-response.js";
import {
  httrSignatureProjectionResponseSchema,
  type HttrSignatureProjectionResponse,
} from "../models/unions/httr-signature-projection-response.js";
import type { Servers } from "../servers.js";

/**
 * High-throughput transcriptomics (HTTR) POD and signature summaries.
 */
export class HazardHttr {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search HTTR POD by cichem_id
   *
   * @remarks
   * Returns HTTR POD records for a batch of Chemical Insights Unique Chemical IDs.
   *
   * @returns List of HTTR POD records
   *
   * @throws {@link HazardHttr.HazardBatchSearchHttrPodByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardBatchSearchHttrPodByCichemId(
    request: HazardHttr.HazardBatchSearchHttrPodByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<HttrPodProjectionResponse[], HazardHttr.HazardBatchSearchHttrPodByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/hazard/profiling/httr/pod/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => httrPodProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: httrPodBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => httrPodProjectionResponseSchema)) },
        errorFactory: HazardHttr.HazardBatchSearchHttrPodByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search HTTR signature by cichem_id
   *
   * @remarks
   * Returns HTTR signature records for a batch of Chemical Insights Unique Chemical IDs. The
   * 'cipher-httr-signature' projection returns a wrapper with signatures and celltype nodes.
   *
   * @returns List of HTTR signature records or wrapper object for cipher-httr-signature projection
   *
   * @throws {@link HazardHttr.HazardBatchSearchHttrSignatureByCichemIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardBatchSearchHttrSignatureByCichemId(
    request: HazardHttr.HazardBatchSearchHttrSignatureByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<HttrSignatureProjectionResponse[], HazardHttr.HazardBatchSearchHttrSignatureByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/hazard/profiling/httr/signature/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => httrSignatureProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: httrSignatureBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => httrSignatureProjectionResponseSchema)) },
        errorFactory: HazardHttr.HazardBatchSearchHttrSignatureByCichemIdError,
      },
      options,
    );
  }

  /**
   * List HTTR POD records
   *
   * @remarks
   * Returns full HTTR POD records ordered by cichem_id and id. total is the page size. Traversal is
   * not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
   * projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardHttr.HazardListHttrPodError} when the API answers with an error status —
   * narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListHttrPod(
    request: HazardHttr.HazardListHttrPodRequest = {},
    options?: RequestOptions,
  ): ApiPromise<HttrPodListResponse, HazardHttr.HazardListHttrPodError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/profiling/httr/pod"),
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
        success: { kind: "json", schema: httrPodListResponseInternalSchema },
        errorFactory: HazardHttr.HazardListHttrPodError,
      },
      options,
    );
  }

  /**
   * List HTTR signature records
   *
   * @remarks
   * Returns full HTTR signature records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size,
   * sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardHttr.HazardListHttrSignatureError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListHttrSignature(
    request: HazardHttr.HazardListHttrSignatureRequest = {},
    options?: RequestOptions,
  ): ApiPromise<HttrSignatureListResponse, HazardHttr.HazardListHttrSignatureError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/profiling/httr/signature"),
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
        success: { kind: "json", schema: httrSignatureListResponseInternalSchema },
        errorFactory: HazardHttr.HazardListHttrSignatureError,
      },
      options,
    );
  }

  /**
   * Search HTTR POD by cichem_id
   *
   * @remarks
   * Returns HTTR POD records for one Chemical Insights Unique Chemical ID. Empty matches return
   * empty list.
   *
   * @returns List of HTTR POD records
   *
   * @throws {@link HazardHttr.HazardSearchHttrPodByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchHttrPodByCichemId(
    request: HazardHttr.HazardSearchHttrPodByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<HttrPodProjectionResponse[], HazardHttr.HazardSearchHttrPodByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/profiling/httr/pod/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => httrPodProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => httrPodProjectionResponseSchema)) },
        errorFactory: HazardHttr.HazardSearchHttrPodByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search HTTR signature by cichem_id
   *
   * @remarks
   * Returns HTTR signature records for one Chemical Insights Unique Chemical ID. Empty matches
   * return empty list.
   *
   * @returns List of HTTR signature records
   *
   * @throws {@link HazardHttr.HazardSearchHttrSignatureByCichemIdError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchHttrSignatureByCichemId(
    request: HazardHttr.HazardSearchHttrSignatureByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<HttrSignatureProjectionResponse[], HazardHttr.HazardSearchHttrSignatureByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/profiling/httr/signature/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => httrSignatureProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => httrSignatureProjectionResponseSchema)) },
        errorFactory: HazardHttr.HazardSearchHttrSignatureByCichemIdError,
      },
      options,
    );
  }
}

export namespace HazardHttr {
  export type HazardBatchSearchHttrPodByCichemIdRequest = {
    /**
     * Response projection. Allowed values: detail (default) or cipher-httr-pod. The uppercase enum
     * name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: HttrPodProjection;
    /** Batch lookup request by cichem_id values */
    body: HttrPodBatchRequest;
  };

  export class HazardBatchSearchHttrPodByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardBatchSearchHttrPodByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardBatchSearchHttrSignatureByCichemIdRequest = {
    /**
     * Response projection. Allowed values: detail (default) or cipher-httr-signature. The uppercase
     * enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: HttrSignatureProjection;
    /** Batch lookup request by cichem_id values */
    body: HttrSignatureBatchRequest;
  };

  export class HazardBatchSearchHttrSignatureByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardBatchSearchHttrSignatureByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListHttrPodRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListHttrPodRequestSchema: Schema<HazardListHttrPodRequest> = s.lazySchema(() =>
    s.object<HazardListHttrPodRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class HazardListHttrPodError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListHttrPodError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListHttrSignatureRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListHttrSignatureRequestSchema: Schema<HazardListHttrSignatureRequest> = s.lazySchema(
    () =>
      s.object<HazardListHttrSignatureRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
  );

  export class HazardListHttrSignatureError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListHttrSignatureError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchHttrPodByCichemIdRequest = {
    /** Chemical Insights Unique Chemical ID */
    cichemId: string;
    /**
     * Response projection: detail (default) or cipher-httr-pod. The uppercase enum name
     * CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: HttrPodProjection;
  };

  export class HazardSearchHttrPodByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchHttrPodByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchHttrSignatureByCichemIdRequest = {
    /** Chemical Insights Unique Chemical ID */
    cichemId: string;
    /**
     * Response projection: detail (default) or cipher-httr-signature. The uppercase enum name
     * CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: HttrSignatureProjection;
  };

  export class HazardSearchHttrSignatureByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchHttrSignatureByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
