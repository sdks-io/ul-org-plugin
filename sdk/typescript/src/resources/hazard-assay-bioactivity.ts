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
  bioactivityAssayListListResponseInternalSchema,
  type BioactivityAssayListListResponse,
} from "../models/bioactivity-assay-list-list-response.js";
import {
  bioactivityAssayListProjectionSchema,
  type BioactivityAssayListProjection,
} from "../models/bioactivity-assay-list-projection.js";
import {
  bioactivityListResponseInternalSchema,
  type BioactivityListResponse,
} from "../models/bioactivity-list-response.js";
import { bioactivityProjectionSchema, type BioactivityProjection } from "../models/bioactivity-projection.js";
import {
  bioactivitySearchResponseSchema,
  type BioactivitySearchResponse,
} from "../models/bioactivity-search-response.js";
import {
  bioactivitySummaryAssayListListResponseInternalSchema,
  type BioactivitySummaryAssayListListResponse,
} from "../models/bioactivity-summary-assay-list-list-response.js";
import {
  bioactivitySummaryAssayListProjectionSchema,
  type BioactivitySummaryAssayListProjection,
} from "../models/bioactivity-summary-assay-list-projection.js";
import {
  bioactivitySummaryListResponseInternalSchema,
  type BioactivitySummaryListResponse,
} from "../models/bioactivity-summary-list-response.js";
import {
  bioactivitySummaryProjectionSchema,
  type BioactivitySummaryProjection,
} from "../models/bioactivity-summary-projection.js";
import {
  minimumBioactivityListResponseInternalSchema,
  type MinimumBioactivityListResponse,
} from "../models/minimum-bioactivity-list-response.js";
import {
  minimumBioactivitySearchResponseSchema,
  type MinimumBioactivitySearchResponse,
} from "../models/minimum-bioactivity-search-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  bioactivityAssayListProjectionResponseSchema,
  type BioactivityAssayListProjectionResponse,
} from "../models/unions/bioactivity-assay-list-projection-response.js";
import {
  bioactivityProjectionResponseSchema,
  type BioactivityProjectionResponse,
} from "../models/unions/bioactivity-projection-response.js";
import {
  bioactivitySummaryAssayListProjectionResponseSchema,
  type BioactivitySummaryAssayListProjectionResponse,
} from "../models/unions/bioactivity-summary-assay-list-projection-response.js";
import {
  bioactivitySummaryProjectionResponseSchema,
  type BioactivitySummaryProjectionResponse,
} from "../models/unions/bioactivity-summary-projection-response.js";
import type { Servers } from "../servers.js";

/**
 * Targeted assay bioactivity, summaries and minimum bioactivity.
 */
export class HazardAssayBioactivity {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * List Bioactivity records
   *
   * @remarks
   * Returns full Bioactivity records ordered by cichem_id and id, using keyset pagination. total is
   * the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats.
   * page, size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssayBioactivity.HazardListBioactivityError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListBioactivity(
    request: HazardAssayBioactivity.HazardListBioactivityRequest = {},
    options?: RequestOptions,
  ): ApiPromise<BioactivityListResponse, HazardAssayBioactivity.HazardListBioactivityError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity"),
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
        success: { kind: "json", schema: bioactivityListResponseInternalSchema },
        errorFactory: HazardAssayBioactivity.HazardListBioactivityError,
      },
      options,
    );
  }

  /**
   * List Bioactivity By Assay List records
   *
   * @remarks
   * Returns full Bioactivity By Assay List records ordered by cichem_id and id, using keyset
   * pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause
   * omissions or repeats. page, size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssayBioactivity.HazardListBioactivityAssayListError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListBioactivityAssayList(
    request: HazardAssayBioactivity.HazardListBioactivityAssayListRequest = {},
    options?: RequestOptions,
  ): ApiPromise<
    BioactivityAssayListListResponse,
    HazardAssayBioactivity.HazardListBioactivityAssayListError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/assay-list"),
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
        success: { kind: "json", schema: bioactivityAssayListListResponseInternalSchema },
        errorFactory: HazardAssayBioactivity.HazardListBioactivityAssayListError,
      },
      options,
    );
  }

  /**
   * List Bioactivity Summary records
   *
   * @remarks
   * Returns full Bioactivity Summary records ordered by cichem_id and id, using keyset pagination.
   * total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or
   * repeats. page, size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssayBioactivity.HazardListBioactivitySummaryError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListBioactivitySummary(
    request: HazardAssayBioactivity.HazardListBioactivitySummaryRequest = {},
    options?: RequestOptions,
  ): ApiPromise<BioactivitySummaryListResponse, HazardAssayBioactivity.HazardListBioactivitySummaryError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/summary"),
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
        success: { kind: "json", schema: bioactivitySummaryListResponseInternalSchema },
        errorFactory: HazardAssayBioactivity.HazardListBioactivitySummaryError,
      },
      options,
    );
  }

  /**
   * List Bioactivity Summary By Assay List records
   *
   * @remarks
   * Returns full Bioactivity Summary By Assay List records ordered by cichem_id and id, using
   * keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can
   * cause omissions or repeats. page, size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssayBioactivity.HazardListBioactivitySummaryAssayListError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListBioactivitySummaryAssayList(
    request: HazardAssayBioactivity.HazardListBioactivitySummaryAssayListRequest = {},
    options?: RequestOptions,
  ): ApiPromise<
    BioactivitySummaryAssayListListResponse,
    HazardAssayBioactivity.HazardListBioactivitySummaryAssayListError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/summary/assay-list"),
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
        success: { kind: "json", schema: bioactivitySummaryAssayListListResponseInternalSchema },
        errorFactory: HazardAssayBioactivity.HazardListBioactivitySummaryAssayListError,
      },
      options,
    );
  }

  /**
   * List Minimum Bioactivity records
   *
   * @remarks
   * Returns full Minimum Bioactivity records ordered by cichem_id and id, using keyset pagination.
   * total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or
   * repeats. page, size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssayBioactivity.HazardListMinimumBioactivityError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListMinimumBioactivity(
    request: HazardAssayBioactivity.HazardListMinimumBioactivityRequest = {},
    options?: RequestOptions,
  ): ApiPromise<MinimumBioactivityListResponse, HazardAssayBioactivity.HazardListMinimumBioactivityError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/minimum"),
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
        success: { kind: "json", schema: minimumBioactivityListResponseInternalSchema },
        errorFactory: HazardAssayBioactivity.HazardListMinimumBioactivityError,
      },
      options,
    );
  }

  /**
   * Search bioactivity-by-assay-list by CIChem id
   *
   * @remarks
   * Returns bioactivity-by-assay-list records for the given CIChem checksum chemical identifier.
   * Use the 'projection' parameter to select 'detail' (default, all columns),
   * 'cipher-potency-assay-list' (compact AC50/cytotoxicity potency by assay list, representative
   * high-confidence active hits only), or 'cipher-potency-tissue' (same, grouped by tissue).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchBioactivityAssayListByCichemId(
    request: HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    BioactivityAssayListProjectionResponse,
    HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/assay-list/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => bioactivityAssayListProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: bioactivityAssayListProjectionResponseSchema },
        errorFactory: HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search bioactivity by aeid
   *
   * @remarks
   * Returns bioactivity records for the given invitrodb assay endpoint id (aeid).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayBioactivity.HazardSearchBioactivityByAeidError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchBioactivityByAeid(
    request: HazardAssayBioactivity.HazardSearchBioactivityByAeidRequest,
    options?: RequestOptions,
  ): ApiPromise<BioactivitySearchResponse, HazardAssayBioactivity.HazardSearchBioactivityByAeidError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/bioactivity/search/by-aeid/{aeid}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "aeid", value: request.aeid, schema: s.int() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: bioactivitySearchResponseSchema },
        errorFactory: HazardAssayBioactivity.HazardSearchBioactivityByAeidError,
      },
      options,
    );
  }

  /**
   * Search bioactivity by CIChem id
   *
   * @remarks
   * Returns bioactivity records for the given CIChem checksum chemical identifier. Use the
   * 'projection' parameter to select 'detail' (default, all columns) or 'cipher-potency-details'
   * (compact potency/cytotoxicity/assay-annotation view).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayBioactivity.HazardSearchBioactivityByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchBioactivityByCichemId(
    request: HazardAssayBioactivity.HazardSearchBioactivityByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    BioactivityProjectionResponse,
    HazardAssayBioactivity.HazardSearchBioactivityByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => bioactivityProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: bioactivityProjectionResponseSchema },
        errorFactory: HazardAssayBioactivity.HazardSearchBioactivityByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search bioactivity-summary-by-assay-list by CIChem id
   *
   * @remarks
   * Returns bioactivity-summary-by-assay-list records for the given CIChem checksum chemical
   * identifier. Supports the `cipher-lst-cov-histo` (assay-list screening coverage) and
   * `cipher-lst-active-histo` (assay-list active endpoint counts) projections.
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdError}
   * when the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchBioactivitySummaryAssayListByCichemId(
    request: HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    BioactivitySummaryAssayListProjectionResponse,
    HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/summary/assay-list/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => bioactivitySummaryAssayListProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: bioactivitySummaryAssayListProjectionResponseSchema },
        errorFactory: HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search bioactivity summary by CIChem id
   *
   * @remarks
   * Returns bioactivity summary records for the given CIChem checksum chemical identifier. Supports
   * 'detail' (default, all columns), 'cipher-ta-exec-sum' (compact executive summary), and
   * 'cipher-assay-summary' (chemistry-enriched summary for the Cipher UI) projections.
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchBioactivitySummaryByCichemId(
    request: HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    BioactivitySummaryProjectionResponse,
    HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/summary/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => bioactivitySummaryProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: bioactivitySummaryProjectionResponseSchema },
        errorFactory: HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search minimum bioactivity by CIChem id
   *
   * @remarks
   * Returns minimum bioactivity records for the given CIChem checksum chemical identifier.
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchMinimumBioactivityByCichemId(
    request: HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    MinimumBioactivitySearchResponse,
    HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/bioactivity/minimum/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: minimumBioactivitySearchResponseSchema },
        errorFactory: HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdError,
      },
      options,
    );
  }
}

export namespace HazardAssayBioactivity {
  export type HazardListBioactivityRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListBioactivityRequestSchema: Schema<HazardListBioactivityRequest> = s.lazySchema(() =>
    s.object<HazardListBioactivityRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class HazardListBioactivityError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListBioactivityError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListBioactivityAssayListRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListBioactivityAssayListRequestSchema: Schema<HazardListBioactivityAssayListRequest> =
    s.lazySchema(() =>
      s.object<HazardListBioactivityAssayListRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListBioactivityAssayListError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListBioactivityAssayListError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListBioactivitySummaryRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListBioactivitySummaryRequestSchema: Schema<HazardListBioactivitySummaryRequest> =
    s.lazySchema(() =>
      s.object<HazardListBioactivitySummaryRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListBioactivitySummaryError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListBioactivitySummaryError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListBioactivitySummaryAssayListRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListBioactivitySummaryAssayListRequestSchema: Schema<HazardListBioactivitySummaryAssayListRequest> =
    s.lazySchema(() =>
      s.object<HazardListBioactivitySummaryAssayListRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListBioactivitySummaryAssayListError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListBioactivitySummaryAssayListError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListMinimumBioactivityRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListMinimumBioactivityRequestSchema: Schema<HazardListMinimumBioactivityRequest> =
    s.lazySchema(() =>
      s.object<HazardListMinimumBioactivityRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListMinimumBioactivityError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListMinimumBioactivityError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchBioactivityAssayListByCichemIdRequest = {
    /** CIChem checksum chemical identifier */
    cichemId: string;
    /**
     * Response projection. The uppercase enum names POTENCY_ASSAY_LIST and POTENCY_TISSUE are also
     * accepted for this query parameter, including surrounding whitespace. A whitespace-only
     * projection defaults to detail.
     */
    projection?: BioactivityAssayListProjection;
  };

  export class HazardSearchBioactivityAssayListByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchBioactivityAssayListByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchBioactivityByAeidRequest = {
    /** invitrodb assay endpoint id (aeid) */
    aeid: number;
  };

  export class HazardSearchBioactivityByAeidError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchBioactivityByAeidError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchBioactivityByCichemIdRequest = {
    /** CIChem checksum chemical identifier */
    cichemId: string;
    /**
     * Projection to return: detail (default), cipher-potency-details. The uppercase enum name
     * CIPHER_PROJECTION is also accepted for this query parameter, including surrounding
     * whitespace.
     */
    projection?: BioactivityProjection;
  };

  export class HazardSearchBioactivityByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchBioactivityByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchBioactivitySummaryAssayListByCichemIdRequest = {
    /** CIChem checksum chemical identifier */
    cichemId: string;
    /**
     * Response projection. The uppercase enum names COVERAGE and ACTIVE are also accepted for this
     * query parameter, including surrounding whitespace. A whitespace-only projection defaults to
     * detail.
     */
    projection?: BioactivitySummaryAssayListProjection;
  };

  export class HazardSearchBioactivitySummaryAssayListByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchBioactivitySummaryAssayListByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchBioactivitySummaryByCichemIdRequest = {
    /** CIChem checksum chemical identifier */
    cichemId: string;
    /**
     * Response projection. Allowed values: detail (default, all columns), cipher-ta-exec-sum
     * (compact executive summary), cipher-assay-summary (chemistry-enriched summary). The uppercase
     * enum names CIPHER_PROJECTION and CIPHER are also accepted for this query parameter, including
     * surrounding whitespace.
     */
    projection?: BioactivitySummaryProjection;
  };

  export class HazardSearchBioactivitySummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchBioactivitySummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchMinimumBioactivityByCichemIdRequest = {
    /** CIChem checksum chemical identifier */
    cichemId: string;
  };

  export class HazardSearchMinimumBioactivityByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchMinimumBioactivityByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
