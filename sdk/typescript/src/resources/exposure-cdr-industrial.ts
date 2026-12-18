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
  cdrIndustrialDataBatchRequestInternalSchema,
  type CdrIndustrialDataBatchRequest,
} from "../models/cdr-industrial-data-batch-request.js";
import {
  cdrIndustrialDataFullSearchResponseSchema,
  type CdrIndustrialDataFullSearchResponse,
} from "../models/cdr-industrial-data-full-search-response.js";
import {
  cdrIndustrialDataListResponseInternalSchema,
  type CdrIndustrialDataListResponse,
} from "../models/cdr-industrial-data-list-response.js";
import {
  cdrIndustrialDataResponseSchema,
  type CdrIndustrialDataResponse,
} from "../models/cdr-industrial-data-response.js";
import {
  cdrIndustrialSummaryBatchRequestInternalSchema,
  type CdrIndustrialSummaryBatchRequest,
} from "../models/cdr-industrial-summary-batch-request.js";
import {
  cdrIndustrialSummaryFullSearchResponseSchema,
  type CdrIndustrialSummaryFullSearchResponse,
} from "../models/cdr-industrial-summary-full-search-response.js";
import {
  cdrIndustrialSummaryListResponseInternalSchema,
  type CdrIndustrialSummaryListResponse,
} from "../models/cdr-industrial-summary-list-response.js";
import {
  cdrIndustrialSummaryResponseSchema,
  type CdrIndustrialSummaryResponse,
} from "../models/cdr-industrial-summary-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import type { Servers } from "../servers.js";

/**
 * EPA CDR industrial use data and summaries.
 */
export class ExposureCdrIndustrial {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search CDR industrial data by cichem_id
   *
   * @remarks
   * Returns CDR industrial data records for a batch of Chemical Insights Chemical Identifiers.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdError} when
   * the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchCdrIndustrialDataByCichemId(
    request: ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    CdrIndustrialDataFullSearchResponse,
    ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/use/cdr/industrial/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: cdrIndustrialDataBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: cdrIndustrialDataFullSearchResponseSchema },
        errorFactory: ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search CDR industrial summary by cichem_id
   *
   * @remarks
   * Returns CDR industrial summary records for a batch of Chemical Insights Chemical Identifiers.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdError}
   * when the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchCdrIndustrialSummaryByCichemId(
    request: ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    CdrIndustrialSummaryFullSearchResponse,
    ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/use/cdr/industrial/summary/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: cdrIndustrialSummaryBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: cdrIndustrialSummaryFullSearchResponseSchema },
        errorFactory: ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdError,
      },
      options,
    );
  }

  /**
   * List CDR industrial data records
   *
   * @remarks
   * Returns full CDR industrial data records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and
   * sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureCdrIndustrial.ExposureListCdrIndustrialDataError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListCdrIndustrialData(
    request: ExposureCdrIndustrial.ExposureListCdrIndustrialDataRequest = {},
    options?: RequestOptions,
  ): ApiPromise<CdrIndustrialDataListResponse, ExposureCdrIndustrial.ExposureListCdrIndustrialDataError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/cdr/industrial"),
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
        success: { kind: "json", schema: cdrIndustrialDataListResponseInternalSchema },
        errorFactory: ExposureCdrIndustrial.ExposureListCdrIndustrialDataError,
      },
      options,
    );
  }

  /**
   * List CDR industrial summary records
   *
   * @remarks
   * Returns full CDR industrial summary records ordered by cichem_id and id. total is the page
   * size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page,
   * size and sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListCdrIndustrialSummary(
    request: ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryRequest = {},
    options?: RequestOptions,
  ): ApiPromise<
    CdrIndustrialSummaryListResponse,
    ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/cdr/industrial/summary"),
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
        success: { kind: "json", schema: cdrIndustrialSummaryListResponseInternalSchema },
        errorFactory: ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryError,
      },
      options,
    );
  }

  /**
   * Search CDR industrial data by CIChem ID
   *
   * @remarks
   * Returns CDR industrial use data for a given Chemical Insights Registry of Chemicals Identifier.
   *
   * @returns Search results. Returns 200 with empty list if no records exist for the CIChem ID.
   *
   * @throws {@link ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchCdrIndustrialDataByCichemId(
    request: ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    CdrIndustrialDataResponse,
    ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/cdr/industrial/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: cdrIndustrialDataResponseSchema },
        errorFactory: ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search CDR industrial summary by CIChem ID
   *
   * @remarks
   * Returns summary of industrial use NAICS categories for a given Chemical Insights Registry of
   * Chemicals Identifier.
   *
   * @returns Search results. Returns 200 with empty array if no records exist for the CIChem ID.
   *
   * @throws {@link ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdError} when
   * the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchCdrIndustrialSummaryByCichemId(
    request: ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    CdrIndustrialSummaryResponse,
    ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/exposure/use/cdr/industrial/summary/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: cdrIndustrialSummaryResponseSchema },
        errorFactory: ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdError,
      },
      options,
    );
  }
}

export namespace ExposureCdrIndustrial {
  export type ExposureBatchSearchCdrIndustrialDataByCichemIdRequest = {
    /** Batch lookup request by cichem_id values */
    body: CdrIndustrialDataBatchRequest;
  };

  export class ExposureBatchSearchCdrIndustrialDataByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchCdrIndustrialDataByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest = {
    /** Batch lookup request by cichem_id values */
    body: CdrIndustrialSummaryBatchRequest;
  };

  export class ExposureBatchSearchCdrIndustrialSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchCdrIndustrialSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListCdrIndustrialDataRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListCdrIndustrialDataRequestSchema: Schema<ExposureListCdrIndustrialDataRequest> =
    s.lazySchema(() =>
      s.object<ExposureListCdrIndustrialDataRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListCdrIndustrialDataError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListCdrIndustrialDataError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListCdrIndustrialSummaryRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListCdrIndustrialSummaryRequestSchema: Schema<ExposureListCdrIndustrialSummaryRequest> =
    s.lazySchema(() =>
      s.object<ExposureListCdrIndustrialSummaryRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListCdrIndustrialSummaryError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListCdrIndustrialSummaryError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchCdrIndustrialDataByCichemIdRequest = {
    /** Chemical Insights Registry of Chemicals Identifier */
    cichemId: string;
  };

  export class ExposureSearchCdrIndustrialDataByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchCdrIndustrialDataByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchCdrIndustrialSummaryByCichemIdRequest = {
    /** Chemical Insights Registry of Chemicals Identifier */
    cichemId: string;
  };

  export class ExposureSearchCdrIndustrialSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchCdrIndustrialSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
