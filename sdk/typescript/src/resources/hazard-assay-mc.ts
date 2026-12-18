import type { AuthSchemes } from "../auth-schemes.js";
import { ApiError, type Declared, type Undeclared } from "../core/api-error.js";
import type { ApiPromise } from "../core/api-promise.js";
import type { RequestOptions } from "../core/api-request.js";
import { anyAuth } from "../core/auth/schemes.js";
import type { RawClient } from "../core/raw-client.js";
import type { ErrorDecoders } from "../core/response-decoder.js";
import * as s from "../core/validation/index.js";
import type { Schema } from "../core/validation/schema.js";
import {
  mcAllDataListResponseInternalSchema,
  type McAllDataListResponse,
} from "../models/mc-all-data-list-response.js";
import {
  mcAllDataSearchResponseSchema,
  type McAllDataSearchResponse,
} from "../models/mc-all-data-search-response.js";
import {
  mcRepresentativeSampleListResponseInternalSchema,
  type McRepresentativeSampleListResponse,
} from "../models/mc-representative-sample-list-response.js";
import {
  mcRepresentativeSampleProjectionSchema,
  type McRepresentativeSampleProjection,
} from "../models/mc-representative-sample-projection.js";
import {
  mcRepresentativeSampleSearchResponseSchema,
  type McRepresentativeSampleSearchResponse,
} from "../models/mc-representative-sample-search-response.js";
import {
  mcSummaryAssayListListResponseInternalSchema,
  type McSummaryAssayListListResponse,
} from "../models/mc-summary-assay-list-list-response.js";
import {
  mcSummaryAssayListSearchResponseSchema,
  type McSummaryAssayListSearchResponse,
} from "../models/mc-summary-assay-list-search-response.js";
import { mcSummaryProjectionSchema, type McSummaryProjection } from "../models/mc-summary-projection.js";
import {
  mcSummarySearchResponseSchema,
  type McSummarySearchResponse,
} from "../models/mc-summary-search-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  mcRepresentativeSampleProjectionResponseSchema,
  type McRepresentativeSampleProjectionResponse,
} from "../models/unions/mc-representative-sample-projection-response.js";
import {
  mcSummaryProjectionResponseInternalSchema,
  type McSummaryProjectionResponse,
} from "../models/unions/mc-summary-projection-response.js";
import type { Servers } from "../servers.js";

/**
 * Targeted assay multi-concentration (MC) data, summaries and representative samples.
 */
export class HazardAssayMc {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * List Mc All Data records
   *
   * @remarks
   * Returns full Mc All Data records ordered by cichem_id and id, using keyset pagination. total is
   * the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats.
   * page, size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssayMc.HazardListMcAllDataError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListMcAllData(
    request: HazardAssayMc.HazardListMcAllDataRequest = {},
    options?: RequestOptions,
  ): ApiPromise<McAllDataListResponse, HazardAssayMc.HazardListMcAllDataError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/mc"),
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
        success: { kind: "json", schema: mcAllDataListResponseInternalSchema },
        errorFactory: HazardAssayMc.HazardListMcAllDataError,
      },
      options,
    );
  }

  /**
   * List Mc Representative Sample records
   *
   * @remarks
   * Returns full Mc Representative Sample records ordered by cichem_id and id, using keyset
   * pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause
   * omissions or repeats. page, size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssayMc.HazardListMcRepresentativeSampleError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListMcRepresentativeSample(
    request: HazardAssayMc.HazardListMcRepresentativeSampleRequest = {},
    options?: RequestOptions,
  ): ApiPromise<McRepresentativeSampleListResponse, HazardAssayMc.HazardListMcRepresentativeSampleError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/mc/representative"),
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
        success: { kind: "json", schema: mcRepresentativeSampleListResponseInternalSchema },
        errorFactory: HazardAssayMc.HazardListMcRepresentativeSampleError,
      },
      options,
    );
  }

  /**
   * List mc bioactivity summary records
   *
   * @remarks
   * Without a projection parameter, returns full mc bioactivity summary records ordered by
   * cichem_id and id, using keyset pagination (limit, nextCursor); total is the page size and
   * traversal is not a snapshot. When a projection parameter is supplied, returns all records
   * without pagination using `cipher-mc-sum-med-ac50` (cichem/DTXSID, median AC50, log10 median
   * AC50). page, size and sort are not supported.
   *
   * @returns Keyset page (no projection) or cipher-mc-sum-med-ac50 search result wrapper (with
   * projection)
   *
   * @throws {@link HazardAssayMc.HazardListMcSummaryError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListMcSummary(
    request: HazardAssayMc.HazardListMcSummaryRequest = {},
    options?: RequestOptions,
  ): ApiPromise<McSummaryProjectionResponse, HazardAssayMc.HazardListMcSummaryError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/mc/summary"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => mcSummaryProjectionSchema)),
          },
          { name: "limit", value: request.limit, schema: s.defaulted(s.int(), 1000) },
          { name: "nextCursor", value: request.nextCursor, schema: s.optional(s.string()) },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: mcSummaryProjectionResponseInternalSchema },
        errorFactory: HazardAssayMc.HazardListMcSummaryError,
      },
      options,
    );
  }

  /**
   * List Mc Bioactivity Summary By Assay List records
   *
   * @remarks
   * Returns full Mc Bioactivity Summary By Assay List records ordered by cichem_id and id, using
   * keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can
   * cause omissions or repeats. page, size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssayMc.HazardListMcSummaryAssayListError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListMcSummaryAssayList(
    request: HazardAssayMc.HazardListMcSummaryAssayListRequest = {},
    options?: RequestOptions,
  ): ApiPromise<McSummaryAssayListListResponse, HazardAssayMc.HazardListMcSummaryAssayListError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/mc/summary/assay-list"),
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
        success: { kind: "json", schema: mcSummaryAssayListListResponseInternalSchema },
        errorFactory: HazardAssayMc.HazardListMcSummaryAssayListError,
      },
      options,
    );
  }

  /**
   * Search mc all data by aeid
   *
   * @remarks
   * Returns mc all data records for the given invitrodb assay endpoint id (aeid).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayMc.HazardSearchMcAllDataByAeidError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchMcAllDataByAeid(
    request: HazardAssayMc.HazardSearchMcAllDataByAeidRequest,
    options?: RequestOptions,
  ): ApiPromise<McAllDataSearchResponse, HazardAssayMc.HazardSearchMcAllDataByAeidError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/mc/search/by-aeid/{aeid}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "aeid", value: request.aeid, schema: s.int() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: mcAllDataSearchResponseSchema },
        errorFactory: HazardAssayMc.HazardSearchMcAllDataByAeidError,
      },
      options,
    );
  }

  /**
   * Search mc all data by CIChem id
   *
   * @remarks
   * Returns mc all data records for the given CIChem checksum chemical identifier.
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayMc.HazardSearchMcAllDataByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchMcAllDataByCichemId(
    request: HazardAssayMc.HazardSearchMcAllDataByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<McAllDataSearchResponse, HazardAssayMc.HazardSearchMcAllDataByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/mc/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: mcAllDataSearchResponseSchema },
        errorFactory: HazardAssayMc.HazardSearchMcAllDataByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search mc representative sample by aeid
   *
   * @remarks
   * Returns mc representative sample records for the given invitrodb assay endpoint id (aeid).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchMcRepresentativeSampleByAeid(
    request: HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidRequest,
    options?: RequestOptions,
  ): ApiPromise<
    McRepresentativeSampleSearchResponse,
    HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/mc/representative/search/by-aeid/{aeid}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "aeid", value: request.aeid, schema: s.int() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: mcRepresentativeSampleSearchResponseSchema },
        errorFactory: HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidError,
      },
      options,
    );
  }

  /**
   * Search mc representative sample by CIChem id
   *
   * @remarks
   * Returns mc representative sample records for the given CIChem checksum chemical identifier.
   * Supports 'detail' (default, all columns) and 'cipher-mbc-dist-histo' (active-hit AC50 potency,
   * compact) projections.
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchMcRepresentativeSampleByCichemId(
    request: HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    McRepresentativeSampleProjectionResponse,
    HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/mc/representative/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => mcRepresentativeSampleProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: mcRepresentativeSampleProjectionResponseSchema },
        errorFactory: HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search mc bioactivity summary by assay list by CIChem id
   *
   * @remarks
   * Returns mc bioactivity summary by assay list records for the given CIChem checksum chemical
   * identifier (exact match).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchMcSummaryAssayListByCichemId(
    request: HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    McSummaryAssayListSearchResponse,
    HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: mcSummaryAssayListSearchResponseSchema },
        errorFactory: HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search mc bioactivity summary by assay list by assay list id
   *
   * @remarks
   * Returns mc bioactivity summary by assay list records for the given invitrodb assay list
   * (collection) id (exact match).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayMc.HazardSearchMcSummaryAssayListByIdError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchMcSummaryAssayListById(
    request: HazardAssayMc.HazardSearchMcSummaryAssayListByIdRequest,
    options?: RequestOptions,
  ): ApiPromise<McSummaryAssayListSearchResponse, HazardAssayMc.HazardSearchMcSummaryAssayListByIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-id/{assayListId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "assayListId", value: request.assayListId, schema: s.int() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: mcSummaryAssayListSearchResponseSchema },
        errorFactory: HazardAssayMc.HazardSearchMcSummaryAssayListByIdError,
      },
      options,
    );
  }

  /**
   * Search mc bioactivity summary by assay list by assay list name
   *
   * @remarks
   * Returns mc bioactivity summary by assay list records whose assay collection (list) name
   * contains the given value, using a case-insensitive partial match (ILIKE).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayMc.HazardSearchMcSummaryAssayListByNameError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchMcSummaryAssayListByName(
    request: HazardAssayMc.HazardSearchMcSummaryAssayListByNameRequest,
    options?: RequestOptions,
  ): ApiPromise<McSummaryAssayListSearchResponse, HazardAssayMc.HazardSearchMcSummaryAssayListByNameError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-name/{assayListName}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "assayListName", value: request.assayListName, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: mcSummaryAssayListSearchResponseSchema },
        errorFactory: HazardAssayMc.HazardSearchMcSummaryAssayListByNameError,
      },
      options,
    );
  }

  /**
   * Search mc bioactivity summary by CIChem id
   *
   * @remarks
   * Returns mc bioactivity summary records for the given CIChem checksum chemical identifier.
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayMc.HazardSearchMcSummaryByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchMcSummaryByCichemId(
    request: HazardAssayMc.HazardSearchMcSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<McSummarySearchResponse, HazardAssayMc.HazardSearchMcSummaryByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/mc/summary/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: mcSummarySearchResponseSchema },
        errorFactory: HazardAssayMc.HazardSearchMcSummaryByCichemIdError,
      },
      options,
    );
  }
}

export namespace HazardAssayMc {
  export type HazardListMcAllDataRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListMcAllDataRequestSchema: Schema<HazardListMcAllDataRequest> = s.lazySchema(() =>
    s.object<HazardListMcAllDataRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class HazardListMcAllDataError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListMcAllDataError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListMcRepresentativeSampleRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListMcRepresentativeSampleRequestSchema: Schema<HazardListMcRepresentativeSampleRequest> =
    s.lazySchema(() =>
      s.object<HazardListMcRepresentativeSampleRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListMcRepresentativeSampleError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListMcRepresentativeSampleError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListMcSummaryRequest = {
    /**
     * Response projection. When omitted, the paginated full list is returned. The uppercase enum
     * name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace. A whitespace-only projection is treated as omitted.
     */
    projection?: McSummaryProjection;
    /**
     * Maximum records per page (1–10000; default 1000). Only applies when projection is not
     * supplied.
     *
     * @default 1000
     */
    limit?: number;
    /**
     * Opaque cursor returned by the preceding page. Only applies when projection is not supplied.
     */
    nextCursor?: string;
  };

  export const hazardListMcSummaryRequestSchema: Schema<HazardListMcSummaryRequest> = s.lazySchema(() =>
    s.object<HazardListMcSummaryRequest>({
      projection: s.optional(s.lazy(() => mcSummaryProjectionSchema)),
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class HazardListMcSummaryError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListMcSummaryError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListMcSummaryAssayListRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListMcSummaryAssayListRequestSchema: Schema<HazardListMcSummaryAssayListRequest> =
    s.lazySchema(() =>
      s.object<HazardListMcSummaryAssayListRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListMcSummaryAssayListError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListMcSummaryAssayListError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchMcAllDataByAeidRequest = {
    /** invitrodb assay endpoint id (aeid) */
    aeid: number;
  };

  export class HazardSearchMcAllDataByAeidError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchMcAllDataByAeidError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchMcAllDataByCichemIdRequest = {
    /** CIChem checksum chemical identifier */
    cichemId: string;
  };

  export class HazardSearchMcAllDataByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchMcAllDataByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchMcRepresentativeSampleByAeidRequest = {
    /** invitrodb assay endpoint id (aeid) */
    aeid: number;
  };

  export class HazardSearchMcRepresentativeSampleByAeidError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchMcRepresentativeSampleByAeidError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchMcRepresentativeSampleByCichemIdRequest = {
    /** CIChem checksum chemical identifier */
    cichemId: string;
    /**
     * Response projection. Allowed values: detail (default, all columns), cipher-mbc-dist-histo
     * (active-hit AC50 potency, compact). The uppercase enum name CIPHER_PROJECTION is also
     * accepted for this query parameter, including surrounding whitespace.
     */
    projection?: McRepresentativeSampleProjection;
  };

  export class HazardSearchMcRepresentativeSampleByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchMcRepresentativeSampleByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchMcSummaryAssayListByCichemIdRequest = {
    /** CIChem checksum chemical identifier */
    cichemId: string;
  };

  export class HazardSearchMcSummaryAssayListByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchMcSummaryAssayListByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchMcSummaryAssayListByIdRequest = {
    /** invitrodb assay list (collection) id */
    assayListId: number;
  };

  export class HazardSearchMcSummaryAssayListByIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchMcSummaryAssayListByIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchMcSummaryAssayListByNameRequest = {
    /** Assay collection (list) name search term (case-insensitive partial match) */
    assayListName: string;
  };

  export class HazardSearchMcSummaryAssayListByNameError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchMcSummaryAssayListByNameError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchMcSummaryByCichemIdRequest = {
    /** CIChem checksum chemical identifier */
    cichemId: string;
  };

  export class HazardSearchMcSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchMcSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
