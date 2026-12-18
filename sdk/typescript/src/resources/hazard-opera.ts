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
  operaCatmosEndpointBatchRequestInternalSchema,
  type OperaCatmosEndpointBatchRequest,
} from "../models/opera-catmos-endpoint-batch-request.js";
import {
  operaCatmosEndpointListResponseInternalSchema,
  type OperaCatmosEndpointListResponse,
} from "../models/opera-catmos-endpoint-list-response.js";
import {
  operaCatmosEndpointProjectionSchema,
  type OperaCatmosEndpointProjection,
} from "../models/opera-catmos-endpoint-projection.js";
import {
  operaCerappComparaEndpointBatchRequestInternalSchema,
  type OperaCerappComparaEndpointBatchRequest,
} from "../models/opera-cerapp-compara-endpoint-batch-request.js";
import {
  operaCerappComparaEndpointListResponseInternalSchema,
  type OperaCerappComparaEndpointListResponse,
} from "../models/opera-cerapp-compara-endpoint-list-response.js";
import {
  operaCerappComparaEndpointProjectionSchema,
  type OperaCerappComparaEndpointProjection,
} from "../models/opera-cerapp-compara-endpoint-projection.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  operaCatmosEndpointProjectionResponseSchema,
  type OperaCatmosEndpointProjectionResponse,
} from "../models/unions/opera-catmos-endpoint-projection-response.js";
import {
  operaCerappComparaEndpointProjectionResponseSchema,
  type OperaCerappComparaEndpointProjectionResponse,
} from "../models/unions/opera-cerapp-compara-endpoint-projection-response.js";
import type { Servers } from "../servers.js";

/**
 * OPERA CatMOS and CERAPP/CoMPARA model endpoint predictions.
 */
export class HazardOpera {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch find OPERA CatMOS endpoint predictions by cichem_id list
   *
   * @remarks
   * Returns all OPERA CatMOS endpoint prediction records for the provided list of cichem_id values.
   * Supports optional 'projection' query parameter. Allowed projection values: detail (default),
   * cipher-catmos. Returns an empty list when no records match (not an error).
   *
   * @returns List of OPERA CatMOS endpoint predictions for the given cichem_id values. Empty list
   * when none found.
   *
   * @throws {@link HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardBatchSearchOperaCatmosEndpointByCichemId(
    request: HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    OperaCatmosEndpointProjectionResponse[],
    HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/hazard/models/catmos/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => operaCatmosEndpointProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: operaCatmosEndpointBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => operaCatmosEndpointProjectionResponseSchema)) },
        errorFactory: HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id list
   *
   * @remarks
   * Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the provided list of cichem_id
   * values. Supports optional 'projection' query parameter. Allowed projection values: detail
   * (default), cipher-compara. Returns an empty list when no records match (not an error).
   *
   * @returns List of OPERA CERAPP/CoMPARA endpoint predictions for the given cichem_id values.
   * Empty list when none found.
   *
   * @throws {@link HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardBatchSearchOperaCerappComparaEndpointByCichemId(
    request: HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    OperaCerappComparaEndpointProjectionResponse[],
    HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/hazard/models/compara/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => operaCerappComparaEndpointProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: {
          kind: "json",
          value: request.body,
          schema: operaCerappComparaEndpointBatchRequestInternalSchema,
        },
      },
      {
        success: {
          kind: "json",
          schema: s.array(s.lazy(() => operaCerappComparaEndpointProjectionResponseSchema)),
        },
        errorFactory: HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdError,
      },
      options,
    );
  }

  /**
   * List OperaCatmosEndpoint records
   *
   * @remarks
   * Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a
   * snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not
   * supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardOpera.HazardListOperaCatmosEndpointError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListOperaCatmosEndpoint(
    request: HazardOpera.HazardListOperaCatmosEndpointRequest = {},
    options?: RequestOptions,
  ): ApiPromise<OperaCatmosEndpointListResponse, HazardOpera.HazardListOperaCatmosEndpointError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/models/catmos"),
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
        success: { kind: "json", schema: operaCatmosEndpointListResponseInternalSchema },
        errorFactory: HazardOpera.HazardListOperaCatmosEndpointError,
      },
      options,
    );
  }

  /**
   * List OperaCerappComparaEndpoint records
   *
   * @remarks
   * Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a
   * snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not
   * supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardOpera.HazardListOperaCerappComparaEndpointError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListOperaCerappComparaEndpoint(
    request: HazardOpera.HazardListOperaCerappComparaEndpointRequest = {},
    options?: RequestOptions,
  ): ApiPromise<
    OperaCerappComparaEndpointListResponse,
    HazardOpera.HazardListOperaCerappComparaEndpointError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/models/compara"),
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
        success: { kind: "json", schema: operaCerappComparaEndpointListResponseInternalSchema },
        errorFactory: HazardOpera.HazardListOperaCerappComparaEndpointError,
      },
      options,
    );
  }

  /**
   * Find OPERA CatMOS endpoint predictions by cichem_id
   *
   * @remarks
   * Returns all OPERA CatMOS endpoint prediction records for the given cichem_id. Supports optional
   * 'projection' query parameter to control response shape:
   * - detail (default): all fields including neighbor arrays
   * - cipher-catmos: optimized fields for Navigator UI (includes neighbor arrays) Returns an empty
   *   list when no records are found (not an error).
   *
   * @returns List of OPERA CatMOS endpoint predictions for the given cichem_id. Empty list when not
   * found.
   *
   * @throws {@link HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchOperaCatmosEndpointByCichemId(
    request: HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    OperaCatmosEndpointProjectionResponse[],
    HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/models/catmos/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => operaCatmosEndpointProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => operaCatmosEndpointProjectionResponseSchema)) },
        errorFactory: HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdError,
      },
      options,
    );
  }

  /**
   * Find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id
   *
   * @remarks
   * Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the given cichem_id. Supports
   * optional 'projection' query parameter to control response shape:
   * - detail (default): all fields including neighbor arrays
   * - cipher-compara: optimized fields for Navigator UI (includes neighbor arrays) Returns an empty
   *   list when no records are found (not an error).
   *
   * @returns List of OPERA CERAPP/CoMPARA endpoint predictions for the given cichem_id. Empty list
   * when not found.
   *
   * @throws {@link HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchOperaCerappComparaEndpointByCichemId(
    request: HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    OperaCerappComparaEndpointProjectionResponse[],
    HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/models/compara/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => operaCerappComparaEndpointProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: {
          kind: "json",
          schema: s.array(s.lazy(() => operaCerappComparaEndpointProjectionResponseSchema)),
        },
        errorFactory: HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdError,
      },
      options,
    );
  }
}

export namespace HazardOpera {
  export type HazardBatchSearchOperaCatmosEndpointByCichemIdRequest = {
    /**
     * Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name
     * CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: OperaCatmosEndpointProjection;
    /** Batch lookup request by cichem_id */
    body: OperaCatmosEndpointBatchRequest;
  };

  export class HazardBatchSearchOperaCatmosEndpointByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardBatchSearchOperaCatmosEndpointByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest = {
    /**
     * Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum
     * name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: OperaCerappComparaEndpointProjection;
    /** Batch lookup request by cichem_id */
    body: OperaCerappComparaEndpointBatchRequest;
  };

  export class HazardBatchSearchOperaCerappComparaEndpointByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardBatchSearchOperaCerappComparaEndpointByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListOperaCatmosEndpointRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListOperaCatmosEndpointRequestSchema: Schema<HazardListOperaCatmosEndpointRequest> =
    s.lazySchema(() =>
      s.object<HazardListOperaCatmosEndpointRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListOperaCatmosEndpointError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListOperaCatmosEndpointError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListOperaCerappComparaEndpointRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListOperaCerappComparaEndpointRequestSchema: Schema<HazardListOperaCerappComparaEndpointRequest> =
    s.lazySchema(() =>
      s.object<HazardListOperaCerappComparaEndpointRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListOperaCerappComparaEndpointError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListOperaCerappComparaEndpointError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchOperaCatmosEndpointByCichemIdRequest = {
    /** Chemical identifier (cichem_id) */
    cichemId: string;
    /**
     * Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name
     * CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: OperaCatmosEndpointProjection;
  };

  export class HazardSearchOperaCatmosEndpointByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchOperaCatmosEndpointByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchOperaCerappComparaEndpointByCichemIdRequest = {
    /** Chemical identifier (cichem_id) */
    cichemId: string;
    /**
     * Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum
     * name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: OperaCerappComparaEndpointProjection;
  };

  export class HazardSearchOperaCerappComparaEndpointByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchOperaCerappComparaEndpointByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
