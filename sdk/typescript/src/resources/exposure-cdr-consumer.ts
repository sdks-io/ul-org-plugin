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
  cdrConsumerDataBatchRequestInternalSchema,
  type CdrConsumerDataBatchRequest,
} from "../models/cdr-consumer-data-batch-request.js";
import {
  cdrConsumerDataFullSearchResponseSchema,
  type CdrConsumerDataFullSearchResponse,
} from "../models/cdr-consumer-data-full-search-response.js";
import {
  cdrConsumerDataListResponseInternalSchema,
  type CdrConsumerDataListResponse,
} from "../models/cdr-consumer-data-list-response.js";
import {
  cdrConsumerDataResponseSchema,
  type CdrConsumerDataResponse,
} from "../models/cdr-consumer-data-response.js";
import {
  cdrConsumerSummaryBatchRequestInternalSchema,
  type CdrConsumerSummaryBatchRequest,
} from "../models/cdr-consumer-summary-batch-request.js";
import {
  cdrConsumerSummaryFullSearchResponseSchema,
  type CdrConsumerSummaryFullSearchResponse,
} from "../models/cdr-consumer-summary-full-search-response.js";
import {
  cdrConsumerSummaryListResponseInternalSchema,
  type CdrConsumerSummaryListResponse,
} from "../models/cdr-consumer-summary-list-response.js";
import {
  cdrConsumerSummaryResponseSchema,
  type CdrConsumerSummaryResponse,
} from "../models/cdr-consumer-summary-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import type { Servers } from "../servers.js";

/**
 * EPA CDR consumer and commercial use data and summaries.
 */
export class ExposureCdrConsumer {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search CDR consumer data by cichem_id
   *
   * @remarks
   * Returns CDR consumer data records for a batch of Chemical Insights Chemical Identifiers.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchCdrConsumerDataByCichemId(
    request: ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    CdrConsumerDataFullSearchResponse,
    ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/use/cdr/consumer/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: cdrConsumerDataBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: cdrConsumerDataFullSearchResponseSchema },
        errorFactory: ExposureCdrConsumer.ExposureBatchSearchCdrConsumerDataByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search CDR consumer summary by cichem_id
   *
   * @remarks
   * Returns CDR consumer summary records for a batch of Chemical Insights Chemical Identifiers.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdError} when
   * the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchCdrConsumerSummaryByCichemId(
    request: ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    CdrConsumerSummaryFullSearchResponse,
    ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/use/cdr/consumer/summary/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: cdrConsumerSummaryBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: cdrConsumerSummaryFullSearchResponseSchema },
        errorFactory: ExposureCdrConsumer.ExposureBatchSearchCdrConsumerSummaryByCichemIdError,
      },
      options,
    );
  }

  /**
   * List CDR consumer data records
   *
   * @remarks
   * Returns full CDR consumer data records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and
   * sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureCdrConsumer.ExposureListCdrConsumerDataError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListCdrConsumerData(
    request: ExposureCdrConsumer.ExposureListCdrConsumerDataRequest = {},
    options?: RequestOptions,
  ): ApiPromise<CdrConsumerDataListResponse, ExposureCdrConsumer.ExposureListCdrConsumerDataError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/cdr/consumer"),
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
        success: { kind: "json", schema: cdrConsumerDataListResponseInternalSchema },
        errorFactory: ExposureCdrConsumer.ExposureListCdrConsumerDataError,
      },
      options,
    );
  }

  /**
   * List CDR consumer summary records
   *
   * @remarks
   * Returns full CDR consumer summary records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and
   * sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureCdrConsumer.ExposureListCdrConsumerSummaryError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListCdrConsumerSummary(
    request: ExposureCdrConsumer.ExposureListCdrConsumerSummaryRequest = {},
    options?: RequestOptions,
  ): ApiPromise<CdrConsumerSummaryListResponse, ExposureCdrConsumer.ExposureListCdrConsumerSummaryError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/cdr/consumer/summary"),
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
        success: { kind: "json", schema: cdrConsumerSummaryListResponseInternalSchema },
        errorFactory: ExposureCdrConsumer.ExposureListCdrConsumerSummaryError,
      },
      options,
    );
  }

  /**
   * Search CDR consumer data by CIChem ID
   *
   * @remarks
   * Returns CDR consumer and commercial use data for a given Chemical Insights Registry of
   * Chemicals Identifier.
   *
   * @returns Search results. Returns 200 with empty data array if no records exist for the CIChem
   * ID.
   *
   * @throws {@link ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchCdrConsumerDataByCichemId(
    request: ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<CdrConsumerDataResponse, ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/cdr/consumer/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: cdrConsumerDataResponseSchema },
        errorFactory: ExposureCdrConsumer.ExposureSearchCdrConsumerDataByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search CDR consumer summary by CIChem ID
   *
   * @remarks
   * Returns summary of commercial or consumer use categories for a given Chemical Insights Registry
   * of Chemicals Identifier.
   *
   * @returns Search results. Returns 200 with empty data array if no records exist for the CIChem
   * ID.
   *
   * @throws {@link ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchCdrConsumerSummaryByCichemId(
    request: ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    CdrConsumerSummaryResponse,
    ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/exposure/use/cdr/consumer/summary/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: cdrConsumerSummaryResponseSchema },
        errorFactory: ExposureCdrConsumer.ExposureSearchCdrConsumerSummaryByCichemIdError,
      },
      options,
    );
  }
}

export namespace ExposureCdrConsumer {
  export type ExposureBatchSearchCdrConsumerDataByCichemIdRequest = {
    /** Batch lookup request by cichem_id values */
    body: CdrConsumerDataBatchRequest;
  };

  export class ExposureBatchSearchCdrConsumerDataByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchCdrConsumerDataByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest = {
    /** Batch lookup request by cichem_id values */
    body: CdrConsumerSummaryBatchRequest;
  };

  export class ExposureBatchSearchCdrConsumerSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchCdrConsumerSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListCdrConsumerDataRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListCdrConsumerDataRequestSchema: Schema<ExposureListCdrConsumerDataRequest> =
    s.lazySchema(() =>
      s.object<ExposureListCdrConsumerDataRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListCdrConsumerDataError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListCdrConsumerDataError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListCdrConsumerSummaryRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListCdrConsumerSummaryRequestSchema: Schema<ExposureListCdrConsumerSummaryRequest> =
    s.lazySchema(() =>
      s.object<ExposureListCdrConsumerSummaryRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListCdrConsumerSummaryError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListCdrConsumerSummaryError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchCdrConsumerDataByCichemIdRequest = {
    /** Chemical Insights Registry of Chemicals Identifier */
    cichemId: string;
  };

  export class ExposureSearchCdrConsumerDataByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchCdrConsumerDataByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchCdrConsumerSummaryByCichemIdRequest = {
    /** Chemical Insights Registry of Chemicals Identifier */
    cichemId: string;
  };

  export class ExposureSearchCdrConsumerSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchCdrConsumerSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
