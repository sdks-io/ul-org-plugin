import type { AuthSchemes } from "../auth-schemes.js";
import { ApiError, type Declared, type Undeclared } from "../core/api-error.js";
import type { ApiPromise } from "../core/api-promise.js";
import type { RequestOptions } from "../core/api-request.js";
import { anyAuth } from "../core/auth/schemes.js";
import type { RawClient } from "../core/raw-client.js";
import type { ErrorDecoders } from "../core/response-decoder.js";
import * as s from "../core/validation/index.js";
import type { Schema } from "../core/validation/schema.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  scAllDataListResponseInternalSchema,
  type ScAllDataListResponse,
} from "../models/sc-all-data-list-response.js";
import {
  scAllDataSearchResponseSchema,
  type ScAllDataSearchResponse,
} from "../models/sc-all-data-search-response.js";
import {
  scRepresentativeSampleListResponseInternalSchema,
  type ScRepresentativeSampleListResponse,
} from "../models/sc-representative-sample-list-response.js";
import {
  scRepresentativeSampleSearchResponseSchema,
  type ScRepresentativeSampleSearchResponse,
} from "../models/sc-representative-sample-search-response.js";
import {
  scSummaryAssayListListResponseInternalSchema,
  type ScSummaryAssayListListResponse,
} from "../models/sc-summary-assay-list-list-response.js";
import {
  scSummaryAssayListSearchResponseSchema,
  type ScSummaryAssayListSearchResponse,
} from "../models/sc-summary-assay-list-search-response.js";
import {
  scSummaryListResponseInternalSchema,
  type ScSummaryListResponse,
} from "../models/sc-summary-list-response.js";
import {
  scSummarySearchResponseSchema,
  type ScSummarySearchResponse,
} from "../models/sc-summary-search-response.js";
import type { Servers } from "../servers.js";

/**
 * Targeted assay single-concentration (SC) data, summaries and representative samples.
 */
export class HazardAssaySc {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * List Sc All Data records
   *
   * @remarks
   * Returns full Sc All Data records ordered by cichem_id and id, using keyset pagination. total is
   * the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats.
   * page, size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssaySc.HazardListScAllDataError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListScAllData(
    request: HazardAssaySc.HazardListScAllDataRequest = {},
    options?: RequestOptions,
  ): ApiPromise<ScAllDataListResponse, HazardAssaySc.HazardListScAllDataError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/sc"),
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
        success: { kind: "json", schema: scAllDataListResponseInternalSchema },
        errorFactory: HazardAssaySc.HazardListScAllDataError,
      },
      options,
    );
  }

  /**
   * List Sc Representative Sample records
   *
   * @remarks
   * Returns full Sc Representative Sample records ordered by cichem_id and id, using keyset
   * pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause
   * omissions or repeats. page, size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssaySc.HazardListScRepresentativeSampleError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListScRepresentativeSample(
    request: HazardAssaySc.HazardListScRepresentativeSampleRequest = {},
    options?: RequestOptions,
  ): ApiPromise<ScRepresentativeSampleListResponse, HazardAssaySc.HazardListScRepresentativeSampleError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/sc/representative"),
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
        success: { kind: "json", schema: scRepresentativeSampleListResponseInternalSchema },
        errorFactory: HazardAssaySc.HazardListScRepresentativeSampleError,
      },
      options,
    );
  }

  /**
   * List Sc Bioactivity Summary records
   *
   * @remarks
   * Returns full Sc Bioactivity Summary records ordered by cichem_id and id, using keyset
   * pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause
   * omissions or repeats. page, size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssaySc.HazardListScSummaryError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListScSummary(
    request: HazardAssaySc.HazardListScSummaryRequest = {},
    options?: RequestOptions,
  ): ApiPromise<ScSummaryListResponse, HazardAssaySc.HazardListScSummaryError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/sc/summary"),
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
        success: { kind: "json", schema: scSummaryListResponseInternalSchema },
        errorFactory: HazardAssaySc.HazardListScSummaryError,
      },
      options,
    );
  }

  /**
   * List Sc Bioactivity Summary By Assay List records
   *
   * @remarks
   * Returns full Sc Bioactivity Summary By Assay List records ordered by cichem_id and id, using
   * keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can
   * cause omissions or repeats. page, size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssaySc.HazardListScSummaryAssayListError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListScSummaryAssayList(
    request: HazardAssaySc.HazardListScSummaryAssayListRequest = {},
    options?: RequestOptions,
  ): ApiPromise<ScSummaryAssayListListResponse, HazardAssaySc.HazardListScSummaryAssayListError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/sc/summary/assay-list"),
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
        success: { kind: "json", schema: scSummaryAssayListListResponseInternalSchema },
        errorFactory: HazardAssaySc.HazardListScSummaryAssayListError,
      },
      options,
    );
  }

  /**
   * Search sc all data by aeid
   *
   * @remarks
   * Returns sc all data records for the given invitrodb assay endpoint id (aeid).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssaySc.HazardSearchScAllDataByAeidError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchScAllDataByAeid(
    request: HazardAssaySc.HazardSearchScAllDataByAeidRequest,
    options?: RequestOptions,
  ): ApiPromise<ScAllDataSearchResponse, HazardAssaySc.HazardSearchScAllDataByAeidError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/sc/search/by-aeid/{aeid}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "aeid", value: request.aeid, schema: s.int() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: scAllDataSearchResponseSchema },
        errorFactory: HazardAssaySc.HazardSearchScAllDataByAeidError,
      },
      options,
    );
  }

  /**
   * Search sc all data by CIChem id
   *
   * @remarks
   * Returns sc all data records for the given CIChem checksum chemical identifier.
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssaySc.HazardSearchScAllDataByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchScAllDataByCichemId(
    request: HazardAssaySc.HazardSearchScAllDataByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<ScAllDataSearchResponse, HazardAssaySc.HazardSearchScAllDataByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/sc/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: scAllDataSearchResponseSchema },
        errorFactory: HazardAssaySc.HazardSearchScAllDataByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search sc representative sample by aeid
   *
   * @remarks
   * Returns sc representative sample records for the given invitrodb assay endpoint id (aeid).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssaySc.HazardSearchScRepresentativeSampleByAeidError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchScRepresentativeSampleByAeid(
    request: HazardAssaySc.HazardSearchScRepresentativeSampleByAeidRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ScRepresentativeSampleSearchResponse,
    HazardAssaySc.HazardSearchScRepresentativeSampleByAeidError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/sc/representative/search/by-aeid/{aeid}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "aeid", value: request.aeid, schema: s.int() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: scRepresentativeSampleSearchResponseSchema },
        errorFactory: HazardAssaySc.HazardSearchScRepresentativeSampleByAeidError,
      },
      options,
    );
  }

  /**
   * Search sc representative sample by CIChem id
   *
   * @remarks
   * Returns sc representative sample records for the given CIChem checksum chemical identifier.
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchScRepresentativeSampleByCichemId(
    request: HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ScRepresentativeSampleSearchResponse,
    HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/sc/representative/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: scRepresentativeSampleSearchResponseSchema },
        errorFactory: HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search sc bioactivity summary by assay list by CIChem id
   *
   * @remarks
   * Returns sc bioactivity summary by assay list records for the given CIChem checksum chemical
   * identifier (exact match).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchScSummaryAssayListByCichemId(
    request: HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ScSummaryAssayListSearchResponse,
    HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: scSummaryAssayListSearchResponseSchema },
        errorFactory: HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search sc bioactivity summary by assay list by assay list id
   *
   * @remarks
   * Returns sc bioactivity summary by assay list records for the given invitrodb assay list
   * (collection) id (exact match).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssaySc.HazardSearchScSummaryAssayListByIdError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchScSummaryAssayListById(
    request: HazardAssaySc.HazardSearchScSummaryAssayListByIdRequest,
    options?: RequestOptions,
  ): ApiPromise<ScSummaryAssayListSearchResponse, HazardAssaySc.HazardSearchScSummaryAssayListByIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-id/{assayListId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "assayListId", value: request.assayListId, schema: s.int() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: scSummaryAssayListSearchResponseSchema },
        errorFactory: HazardAssaySc.HazardSearchScSummaryAssayListByIdError,
      },
      options,
    );
  }

  /**
   * Search sc bioactivity summary by assay list by assay list name
   *
   * @remarks
   * Returns sc bioactivity summary by assay list records whose assay collection (list) name
   * contains the given value, using a case-insensitive partial match (ILIKE).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssaySc.HazardSearchScSummaryAssayListByNameError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchScSummaryAssayListByName(
    request: HazardAssaySc.HazardSearchScSummaryAssayListByNameRequest,
    options?: RequestOptions,
  ): ApiPromise<ScSummaryAssayListSearchResponse, HazardAssaySc.HazardSearchScSummaryAssayListByNameError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-name/{assayListName}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "assayListName", value: request.assayListName, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: scSummaryAssayListSearchResponseSchema },
        errorFactory: HazardAssaySc.HazardSearchScSummaryAssayListByNameError,
      },
      options,
    );
  }

  /**
   * Search sc bioactivity summary by CIChem id
   *
   * @remarks
   * Returns sc bioactivity summary records for the given CIChem checksum chemical identifier.
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssaySc.HazardSearchScSummaryByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchScSummaryByCichemId(
    request: HazardAssaySc.HazardSearchScSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<ScSummarySearchResponse, HazardAssaySc.HazardSearchScSummaryByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/sc/summary/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: scSummarySearchResponseSchema },
        errorFactory: HazardAssaySc.HazardSearchScSummaryByCichemIdError,
      },
      options,
    );
  }
}

export namespace HazardAssaySc {
  export type HazardListScAllDataRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListScAllDataRequestSchema: Schema<HazardListScAllDataRequest> = s.lazySchema(() =>
    s.object<HazardListScAllDataRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class HazardListScAllDataError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListScAllDataError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListScRepresentativeSampleRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListScRepresentativeSampleRequestSchema: Schema<HazardListScRepresentativeSampleRequest> =
    s.lazySchema(() =>
      s.object<HazardListScRepresentativeSampleRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListScRepresentativeSampleError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListScRepresentativeSampleError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListScSummaryRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListScSummaryRequestSchema: Schema<HazardListScSummaryRequest> = s.lazySchema(() =>
    s.object<HazardListScSummaryRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class HazardListScSummaryError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListScSummaryError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListScSummaryAssayListRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListScSummaryAssayListRequestSchema: Schema<HazardListScSummaryAssayListRequest> =
    s.lazySchema(() =>
      s.object<HazardListScSummaryAssayListRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListScSummaryAssayListError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListScSummaryAssayListError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchScAllDataByAeidRequest = {
    /** invitrodb assay endpoint id (aeid) */
    aeid: number;
  };

  export class HazardSearchScAllDataByAeidError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchScAllDataByAeidError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchScAllDataByCichemIdRequest = {
    /** CIChem checksum chemical identifier */
    cichemId: string;
  };

  export class HazardSearchScAllDataByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchScAllDataByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchScRepresentativeSampleByAeidRequest = {
    /** invitrodb assay endpoint id (aeid) */
    aeid: number;
  };

  export class HazardSearchScRepresentativeSampleByAeidError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchScRepresentativeSampleByAeidError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchScRepresentativeSampleByCichemIdRequest = {
    /** CIChem checksum chemical identifier */
    cichemId: string;
  };

  export class HazardSearchScRepresentativeSampleByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchScRepresentativeSampleByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchScSummaryAssayListByCichemIdRequest = {
    /** CIChem checksum chemical identifier */
    cichemId: string;
  };

  export class HazardSearchScSummaryAssayListByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchScSummaryAssayListByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchScSummaryAssayListByIdRequest = {
    /** invitrodb assay list (collection) id */
    assayListId: number;
  };

  export class HazardSearchScSummaryAssayListByIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchScSummaryAssayListByIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchScSummaryAssayListByNameRequest = {
    /** Assay collection (list) name search term (case-insensitive partial match) */
    assayListName: string;
  };

  export class HazardSearchScSummaryAssayListByNameError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchScSummaryAssayListByNameError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchScSummaryByCichemIdRequest = {
    /** CIChem checksum chemical identifier */
    cichemId: string;
  };

  export class HazardSearchScSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchScSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
