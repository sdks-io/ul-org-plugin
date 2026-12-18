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
  iviveInVivoBatchRequestInternalSchema,
  type IviveInVivoBatchRequest,
} from "../models/ivive-in-vivo-batch-request.js";
import {
  iviveInVivoFullResponseSchema,
  type IviveInVivoFullResponse,
} from "../models/ivive-in-vivo-full-response.js";
import {
  iviveInVivoListResponseInternalSchema,
  type IviveInVivoListResponse,
} from "../models/ivive-in-vivo-list-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import type { Servers } from "../servers.js";

/**
 * IVIVE in vivo data.
 */
export class ExposureIviveInVivo {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search in vivo data by CiChem ID
   *
   * @remarks
   * Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal
   * studies, for multiple Chemical Insights identifiers. Human data are used by default when
   * available.
   *
   * @returns In vivo records found (may be empty array)
   *
   * @throws {@link ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchIviveInVivoByCichemId(
    request: ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    IviveInVivoFullResponse[],
    ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/ivive/invivo/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: iviveInVivoBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => iviveInVivoFullResponseSchema)) },
        errorFactory: ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdError,
      },
      options,
    );
  }

  /**
   * List in vivo records
   *
   * @remarks
   * Returns full in vivo records ordered by cichem_id and id. total is the page size. Traversal is
   * not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not
   * supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureIviveInVivo.ExposureListIviveInVivoError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListIviveInVivo(
    request: ExposureIviveInVivo.ExposureListIviveInVivoRequest = {},
    options?: RequestOptions,
  ): ApiPromise<IviveInVivoListResponse, ExposureIviveInVivo.ExposureListIviveInVivoError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/ivive/invivo"),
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
        success: { kind: "json", schema: iviveInVivoListResponseInternalSchema },
        errorFactory: ExposureIviveInVivo.ExposureListIviveInVivoError,
      },
      options,
    );
  }

  /**
   * Search in vivo data by CiChem ID
   *
   * @remarks
   * Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal
   * studies, for a specific Chemical Insights identifier. Human data are used by default when
   * available.
   *
   * @returns In vivo records found (may be empty array)
   *
   * @throws {@link ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchIviveInVivoByCichemId(
    request: ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<IviveInVivoFullResponse[], ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/ivive/invivo/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => iviveInVivoFullResponseSchema)) },
        errorFactory: ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdError,
      },
      options,
    );
  }
}

export namespace ExposureIviveInVivo {
  export type ExposureBatchSearchIviveInVivoByCichemIdRequest = {
    /** Batch search request with CiChem IDs */
    body: IviveInVivoBatchRequest;
  };

  export class ExposureBatchSearchIviveInVivoByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchIviveInVivoByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListIviveInVivoRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListIviveInVivoRequestSchema: Schema<ExposureListIviveInVivoRequest> = s.lazySchema(
    () =>
      s.object<ExposureListIviveInVivoRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
  );

  export class ExposureListIviveInVivoError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListIviveInVivoError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchIviveInVivoByCichemIdRequest = {
    /** Internal chemical identifier used by Chemical Insights. */
    cichemId: string;
  };

  export class ExposureSearchIviveInVivoByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchIviveInVivoByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
