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
  assayAnnotationListResponseInternalSchema,
  type AssayAnnotationListResponse,
} from "../models/assay-annotation-list-response.js";
import {
  assayAnnotationSearchResponseSchema,
  type AssayAnnotationSearchResponse,
} from "../models/assay-annotation-search-response.js";
import {
  assayListListResponseInternalSchema,
  type AssayListListResponse,
} from "../models/assay-list-list-response.js";
import {
  assayListSearchResponseSchema,
  type AssayListSearchResponse,
} from "../models/assay-list-search-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import type { Servers } from "../servers.js";

/**
 * Targeted assay annotations and assay lists.
 */
export class HazardAssayAnnotation {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * List Assay Annotation records
   *
   * @remarks
   * Returns full Assay Annotation records ordered by id, using keyset pagination. total is the page
   * size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page,
   * size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssayAnnotation.HazardListAssayAnnotationError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListAssayAnnotation(
    request: HazardAssayAnnotation.HazardListAssayAnnotationRequest = {},
    options?: RequestOptions,
  ): ApiPromise<AssayAnnotationListResponse, HazardAssayAnnotation.HazardListAssayAnnotationError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/assay-annotation"),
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
        success: { kind: "json", schema: assayAnnotationListResponseInternalSchema },
        errorFactory: HazardAssayAnnotation.HazardListAssayAnnotationError,
      },
      options,
    );
  }

  /**
   * List Assay Lists records
   *
   * @remarks
   * Returns full Assay Lists records ordered by id, using keyset pagination. total is the page
   * size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page,
   * size, sort and projection are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link HazardAssayAnnotation.HazardListAssayListError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardListAssayList(
    request: HazardAssayAnnotation.HazardListAssayListRequest = {},
    options?: RequestOptions,
  ): ApiPromise<AssayListListResponse, HazardAssayAnnotation.HazardListAssayListError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/assay-lists"),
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
        success: { kind: "json", schema: assayListListResponseInternalSchema },
        errorFactory: HazardAssayAnnotation.HazardListAssayListError,
      },
      options,
    );
  }

  /**
   * Search assay annotations by aeid
   *
   * @remarks
   * Returns assay annotation records for an invitrodb assay endpoint id (aeid).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchAssayAnnotationByAeid(
    request: HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidRequest,
    options?: RequestOptions,
  ): ApiPromise<AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/assay-annotation/search/by-aeid/{aeid}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "aeid", value: request.aeid, schema: s.int() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: assayAnnotationSearchResponseSchema },
        errorFactory: HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidError,
      },
      options,
    );
  }

  /**
   * Search assay annotations by assay name
   *
   * @remarks
   * Returns assay annotation records matching a human-readable assay name (case-insensitive).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchAssayAnnotationByAssayName(
    request: HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameRequest,
    options?: RequestOptions,
  ): ApiPromise<
    AssayAnnotationSearchResponse,
    HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/assay-annotation/search/by-assay-name/{assayName}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "assayName", value: request.assayName, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: assayAnnotationSearchResponseSchema },
        errorFactory: HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameError,
      },
      options,
    );
  }

  /**
   * Search assay annotations by NCBI taxon id
   *
   * @remarks
   * Returns assay annotation records for a NCBI taxonomy id of the assay organism.
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchAssayAnnotationByNcbiTaxonId(
    request: HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    AssayAnnotationSearchResponse,
    HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/assay-annotation/search/by-ncbi-taxon-id/{ncbiTaxonId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "ncbiTaxonId", value: request.ncbiTaxonId, schema: s.int() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: assayAnnotationSearchResponseSchema },
        errorFactory: HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdError,
      },
      options,
    );
  }

  /**
   * Search assay annotations by official gene symbol
   *
   * @remarks
   * Returns assay annotation records whose semicolon-delimited official gene symbol list contains
   * the given symbol (case-insensitive, partial match).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchAssayAnnotationByOfficialSymbol(
    request: HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolRequest,
    options?: RequestOptions,
  ): ApiPromise<
    AssayAnnotationSearchResponse,
    HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/assay-annotation/search/by-official-symbol/{symbol}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "symbol", value: request.symbol, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: assayAnnotationSearchResponseSchema },
        errorFactory: HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolError,
      },
      options,
    );
  }

  /**
   * Search assay annotations by tissue
   *
   * @remarks
   * Returns assay annotation records matching a tissue of origin (case-insensitive).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchAssayAnnotationByTissue(
    request: HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueRequest,
    options?: RequestOptions,
  ): ApiPromise<
    AssayAnnotationSearchResponse,
    HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/hazard/targeted-assays/assay-annotation/search/by-tissue/{tissue}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "tissue", value: request.tissue, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: assayAnnotationSearchResponseSchema },
        errorFactory: HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueError,
      },
      options,
    );
  }

  /**
   * Search assay lists by aeid
   *
   * @remarks
   * Returns assay list records containing an invitrodb assay endpoint id (aeid).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayAnnotation.HazardSearchAssayListByAeidError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchAssayListByAeid(
    request: HazardAssayAnnotation.HazardSearchAssayListByAeidRequest,
    options?: RequestOptions,
  ): ApiPromise<AssayListSearchResponse, HazardAssayAnnotation.HazardSearchAssayListByAeidError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/assay-lists/search/by-aeid/{aeid}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "aeid", value: request.aeid, schema: s.int() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: assayListSearchResponseSchema },
        errorFactory: HazardAssayAnnotation.HazardSearchAssayListByAeidError,
      },
      options,
    );
  }

  /**
   * Search assay lists by name
   *
   * @remarks
   * Returns assay list records matching an assay collection (list) name (case-insensitive).
   *
   * @returns Search result wrapper
   *
   * @throws {@link HazardAssayAnnotation.HazardSearchAssayListByNameError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchAssayListByName(
    request: HazardAssayAnnotation.HazardSearchAssayListByNameRequest,
    options?: RequestOptions,
  ): ApiPromise<AssayListSearchResponse, HazardAssayAnnotation.HazardSearchAssayListByNameError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/targeted-assays/assay-lists/search/by-name/{name}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "name", value: request.name, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: assayListSearchResponseSchema },
        errorFactory: HazardAssayAnnotation.HazardSearchAssayListByNameError,
      },
      options,
    );
  }
}

export namespace HazardAssayAnnotation {
  export type HazardListAssayAnnotationRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListAssayAnnotationRequestSchema: Schema<HazardListAssayAnnotationRequest> =
    s.lazySchema(() =>
      s.object<HazardListAssayAnnotationRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class HazardListAssayAnnotationError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListAssayAnnotationError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardListAssayListRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const hazardListAssayListRequestSchema: Schema<HazardListAssayListRequest> = s.lazySchema(() =>
    s.object<HazardListAssayListRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class HazardListAssayListError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardListAssayListError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchAssayAnnotationByAeidRequest = {
    /** invitrodb assay endpoint id (aeid) */
    aeid: number;
  };

  export class HazardSearchAssayAnnotationByAeidError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchAssayAnnotationByAeidError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchAssayAnnotationByAssayNameRequest = {
    /** Human-readable assay name (case-insensitive) */
    assayName: string;
  };

  export class HazardSearchAssayAnnotationByAssayNameError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchAssayAnnotationByAssayNameError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchAssayAnnotationByNcbiTaxonIdRequest = {
    /** NCBI taxonomy id of the assay organism */
    ncbiTaxonId: number;
  };

  export class HazardSearchAssayAnnotationByNcbiTaxonIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchAssayAnnotationByNcbiTaxonIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchAssayAnnotationByOfficialSymbolRequest = {
    /**
     * Official gene symbol to search for within the semicolon-delimited gene symbol list
     * (case-insensitive, partial match)
     */
    symbol: string;
  };

  export class HazardSearchAssayAnnotationByOfficialSymbolError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchAssayAnnotationByOfficialSymbolError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchAssayAnnotationByTissueRequest = {
    /** Tissue of origin for the assay system (case-insensitive) */
    tissue: string;
  };

  export class HazardSearchAssayAnnotationByTissueError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchAssayAnnotationByTissueError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchAssayListByAeidRequest = {
    /** invitrodb assay endpoint id (aeid) */
    aeid: number;
  };

  export class HazardSearchAssayListByAeidError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchAssayListByAeidError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type HazardSearchAssayListByNameRequest = {
    /** Assay collection (list) name (case-insensitive) */
    name: string;
  };

  export class HazardSearchAssayListByNameError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchAssayListByNameError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
