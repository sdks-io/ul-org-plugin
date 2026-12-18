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
  inVivoSummaryBatchByCichemIdRequestInternalSchema,
  type InVivoSummaryBatchByCichemIdRequest,
} from "../models/in-vivo-summary-batch-by-cichem-id-request.js";
import {
  inVivoSummaryListResponseInternalSchema,
  type InVivoSummaryListResponse,
} from "../models/in-vivo-summary-list-response.js";
import {
  inVivoSummaryProjectionSchema,
  type InVivoSummaryProjection,
} from "../models/in-vivo-summary-projection.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  inVivoSummaryLookupProjectionResponseSchema,
  type InVivoSummaryLookupProjectionResponse,
} from "../models/unions/in-vivo-summary-lookup-projection-response.js";
import type { Servers } from "../servers.js";

/**
 * In vivo study summaries.
 */
export class HazardInVivo {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search in vivo summary by cichem_id
   *
   * @remarks
   * Returns all matching in vivo records for a batch of Chemical Insights Unique Chemical IDs using
   * the selected projection, without pagination or sorting.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardBatchSearchInVivoSummaryByCichemId(
    request: HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    InVivoSummaryLookupProjectionResponse,
    HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/hazard/in-vivo/summaries/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => inVivoSummaryProjectionSchema)),
          },
        ],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: {
          kind: "json",
          value: request.body,
          schema: inVivoSummaryBatchByCichemIdRequestInternalSchema,
        },
      },
      {
        success: { kind: "json", schema: inVivoSummaryLookupProjectionResponseSchema },
        errorFactory: HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdError,
      },
      options,
    );
  }

  /**
   * List in vivo summary records
   *
   * @remarks
   * Returns full in vivo summary records ordered by cichem_id and id using keyset pagination. total
   * is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or
   * repeats. page, size and sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardInVivo.HazardListInVivoSummaryError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListInVivoSummary(
    request: HazardInVivo.HazardListInVivoSummaryRequest = {},
    options?: RequestOptions,
  ): ApiPromise<InVivoSummaryListResponse, HazardInVivo.HazardListInVivoSummaryError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/in-vivo/summaries"),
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
        success: { kind: "json", schema: inVivoSummaryListResponseInternalSchema },
        errorFactory: HazardInVivo.HazardListInVivoSummaryError,
      },
      options,
    );
  }

  /**
   * Search in vivo summary by cichem_id
   *
   * @remarks
   * Returns all matching records for one Chemical Insights Unique Chemical ID using the selected
   * projection, without pagination or sorting. The cipher-exec-summary projection returns its
   * existing aggregated hierarchy.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link HazardInVivo.HazardSearchInVivoSummaryByCichemIdError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchInVivoSummaryByCichemId(
    request: HazardInVivo.HazardSearchInVivoSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    InVivoSummaryLookupProjectionResponse,
    HazardInVivo.HazardSearchInVivoSummaryByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/in-vivo/summaries/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => inVivoSummaryProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: inVivoSummaryLookupProjectionResponseSchema },
        errorFactory: HazardInVivo.HazardSearchInVivoSummaryByCichemIdError,
      },
      options,
    );
  }
}

export namespace HazardInVivo {
  export type HazardBatchSearchInVivoSummaryByCichemIdRequest = {
    /**
     * Response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human,
     * in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase
     * enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE,
     * IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query
     * parameter, including surrounding whitespace.
     */
    projection?: InVivoSummaryProjection;
    /** Batch lookup request by cichem_id values */
    body: InVivoSummaryBatchByCichemIdRequest;
  };

  export class HazardBatchSearchInVivoSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardBatchSearchInVivoSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListInVivoSummaryRequest = {
    /** Maximum records per page (1-10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListInVivoSummaryRequestSchema: Schema<HazardListInVivoSummaryRequest> = s.lazySchema(
    () =>
      s.object<HazardListInVivoSummaryRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
  );

  export class HazardListInVivoSummaryError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListInVivoSummaryError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchInVivoSummaryByCichemIdRequest = {
    /** Chemical Insights Unique Chemical ID */
    cichemId: string;
    /**
     * Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
     * in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening,
     * in-vivo-mortality-response. The uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN,
     * IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also
     * accepted for this query parameter, including surrounding whitespace.
     */
    projection?: InVivoSummaryProjection;
  };

  export class HazardSearchInVivoSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchInVivoSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
