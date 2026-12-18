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
  toxcastArPathwayModelBatchRequestInternalSchema,
  type ToxcastArPathwayModelBatchRequest,
} from "../models/toxcast-ar-pathway-model-batch-request.js";
import {
  toxcastArPathwayModelListResponseInternalSchema,
  type ToxcastArPathwayModelListResponse,
} from "../models/toxcast-ar-pathway-model-list-response.js";
import {
  toxcastArPathwayModelProjectionSchema,
  type ToxcastArPathwayModelProjection,
} from "../models/toxcast-ar-pathway-model-projection.js";
import {
  toxcastErPathwayModelBatchRequestInternalSchema,
  type ToxcastErPathwayModelBatchRequest,
} from "../models/toxcast-er-pathway-model-batch-request.js";
import {
  toxcastErPathwayModelListResponseInternalSchema,
  type ToxcastErPathwayModelListResponse,
} from "../models/toxcast-er-pathway-model-list-response.js";
import {
  toxcastErPathwayModelProjectionSchema,
  type ToxcastErPathwayModelProjection,
} from "../models/toxcast-er-pathway-model-projection.js";
import {
  toxcastArPathwayModelProjectionResponseSchema,
  type ToxcastArPathwayModelProjectionResponse,
} from "../models/unions/toxcast-ar-pathway-model-projection-response.js";
import {
  toxcastErPathwayModelProjectionResponseSchema,
  type ToxcastErPathwayModelProjectionResponse,
} from "../models/unions/toxcast-er-pathway-model-projection-response.js";
import type { Servers } from "../servers.js";

/**
 * ToxCast androgen receptor (AR) and estrogen receptor (ER) pathway models.
 */
export class HazardToxCast {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search ToxCast AR pathway models by CIChem IDs
   *
   * @remarks
   * Returns ToxCast androgen receptor pathway model predictions for multiple CIChem identifiers.
   * Supports optional 'projection' query parameter. Allowed projection values: detail (default),
   * cipher-toxcast-ar. Maximum batch size is 1000.
   *
   * @returns Successful retrieval
   *
   * @throws {@link HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardBatchSearchToxcastArPathwayModelByCichemId(
    request: HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ToxcastArPathwayModelProjectionResponse[],
    HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/hazard/models/toxcast/ar/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => toxcastArPathwayModelProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: toxcastArPathwayModelBatchRequestInternalSchema },
      },
      {
        success: {
          kind: "json",
          schema: s.array(s.lazy(() => toxcastArPathwayModelProjectionResponseSchema)),
        },
        errorFactory: HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search ToxCast ER pathway models by CIChem IDs
   *
   * @remarks
   * Returns ToxCast estrogen receptor pathway model predictions for multiple CIChem identifiers.
   * Supports optional 'projection' query parameter. Allowed projection values: detail (default),
   * cipher-toxcast-er. Maximum batch size is 1000.
   *
   * @returns Successful retrieval
   *
   * @throws {@link HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardBatchSearchToxcastErPathwayModelByCichemId(
    request: HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ToxcastErPathwayModelProjectionResponse[],
    HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/hazard/models/toxcast/er/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => toxcastErPathwayModelProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: toxcastErPathwayModelBatchRequestInternalSchema },
      },
      {
        success: {
          kind: "json",
          schema: s.array(s.lazy(() => toxcastErPathwayModelProjectionResponseSchema)),
        },
        errorFactory: HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdError,
      },
      options,
    );
  }

  /**
   * List ToxcastArPathwayModel records
   *
   * @remarks
   * Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a
   * snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not
   * supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardToxCast.HazardListToxcastArPathwayModelError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListToxcastArPathwayModel(
    request: HazardToxCast.HazardListToxcastArPathwayModelRequest = {},
    options?: RequestOptions,
  ): ApiPromise<ToxcastArPathwayModelListResponse, HazardToxCast.HazardListToxcastArPathwayModelError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/models/toxcast/ar"),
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
        success: { kind: "json", schema: toxcastArPathwayModelListResponseInternalSchema },
        errorFactory: HazardToxCast.HazardListToxcastArPathwayModelError,
      },
      options,
    );
  }

  /**
   * List ToxcastErPathwayModel records
   *
   * @remarks
   * Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a
   * snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not
   * supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardToxCast.HazardListToxcastErPathwayModelError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListToxcastErPathwayModel(
    request: HazardToxCast.HazardListToxcastErPathwayModelRequest = {},
    options?: RequestOptions,
  ): ApiPromise<ToxcastErPathwayModelListResponse, HazardToxCast.HazardListToxcastErPathwayModelError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/models/toxcast/er"),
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
        success: { kind: "json", schema: toxcastErPathwayModelListResponseInternalSchema },
        errorFactory: HazardToxCast.HazardListToxcastErPathwayModelError,
      },
      options,
    );
  }

  /**
   * Find ToxCast AR pathway models by CIChem ID
   *
   * @remarks
   * Returns all ToxCast androgen receptor pathway model predictions for the specified CIChem
   * identifier. Supports optional 'projection' query parameter to control response shape:
   * - detail (default): all fields including confidence intervals, cytotoxicity, and pseudo AC
   *   metrics
   * - cipher-toxcast-ar: flattened agonist and antagonist model results Returns an empty list if no
   *   results are found.
   *
   * @returns Successful retrieval
   *
   * @throws {@link HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchToxcastArPathwayModelByCichemId(
    request: HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ToxcastArPathwayModelProjectionResponse[],
    HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/models/toxcast/ar/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => toxcastArPathwayModelProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: {
          kind: "json",
          schema: s.array(s.lazy(() => toxcastArPathwayModelProjectionResponseSchema)),
        },
        errorFactory: HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdError,
      },
      options,
    );
  }

  /**
   * Find ToxCast ER pathway models by CIChem ID
   *
   * @remarks
   * Returns all ToxCast estrogen receptor pathway model predictions for the specified CIChem
   * identifier. Supports optional 'projection' query parameter to control response shape:
   * - detail (default): all fields including threshold values and references
   * - cipher-toxcast-er: fields for the Navigator UI Returns an empty list if no results are found.
   *
   * @returns Successful retrieval
   *
   * @throws {@link HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchToxcastErPathwayModelByCichemId(
    request: HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ToxcastErPathwayModelProjectionResponse[],
    HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/models/toxcast/er/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => toxcastErPathwayModelProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: {
          kind: "json",
          schema: s.array(s.lazy(() => toxcastErPathwayModelProjectionResponseSchema)),
        },
        errorFactory: HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdError,
      },
      options,
    );
  }
}

export namespace HazardToxCast {
  export type HazardBatchSearchToxcastArPathwayModelByCichemIdRequest = {
    /**
     * Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum
     * name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: ToxcastArPathwayModelProjection;
    /** Batch request containing CIChem IDs */
    body: ToxcastArPathwayModelBatchRequest;
  };

  export class HazardBatchSearchToxcastArPathwayModelByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardBatchSearchToxcastArPathwayModelByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardBatchSearchToxcastErPathwayModelByCichemIdRequest = {
    /**
     * Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum
     * name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: ToxcastErPathwayModelProjection;
    /** Batch request containing CIChem IDs */
    body: ToxcastErPathwayModelBatchRequest;
  };

  export class HazardBatchSearchToxcastErPathwayModelByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardBatchSearchToxcastErPathwayModelByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListToxcastArPathwayModelRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListToxcastArPathwayModelRequestSchema: Schema<HazardListToxcastArPathwayModelRequest> =
    s.lazySchema(() =>
      s.object<HazardListToxcastArPathwayModelRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListToxcastArPathwayModelError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListToxcastArPathwayModelError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListToxcastErPathwayModelRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListToxcastErPathwayModelRequestSchema: Schema<HazardListToxcastErPathwayModelRequest> =
    s.lazySchema(() =>
      s.object<HazardListToxcastErPathwayModelRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListToxcastErPathwayModelError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListToxcastErPathwayModelError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchToxcastArPathwayModelByCichemIdRequest = {
    /** CIChem chemical identifier */
    cichemId: string;
    /**
     * Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum
     * name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: ToxcastArPathwayModelProjection;
  };

  export class HazardSearchToxcastArPathwayModelByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchToxcastArPathwayModelByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchToxcastErPathwayModelByCichemIdRequest = {
    /** CIChem chemical identifier */
    cichemId: string;
    /**
     * Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum
     * name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: ToxcastErPathwayModelProjection;
  };

  export class HazardSearchToxcastErPathwayModelByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchToxcastErPathwayModelByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
