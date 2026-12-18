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
  functionCategoryDefinitionDetailSearchResponseSchema,
  type FunctionCategoryDefinitionDetailSearchResponse,
} from "../models/function-category-definition-detail-search-response.js";
import {
  functionCategoryDefinitionListResponseInternalSchema,
  type FunctionCategoryDefinitionListResponse,
} from "../models/function-category-definition-list-response.js";
import {
  listPresenceKeywordDefinitionDetailSearchResponseSchema,
  type ListPresenceKeywordDefinitionDetailSearchResponse,
} from "../models/list-presence-keyword-definition-detail-search-response.js";
import {
  listPresenceKeywordDefinitionListResponseInternalSchema,
  type ListPresenceKeywordDefinitionListResponse,
} from "../models/list-presence-keyword-definition-list-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  pucDefinitionDetailSearchResponseSchema,
  type PucDefinitionDetailSearchResponse,
} from "../models/puc-definition-detail-search-response.js";
import {
  pucDefinitionListResponseInternalSchema,
  type PucDefinitionListResponse,
} from "../models/puc-definition-list-response.js";
import type { Servers } from "../servers.js";

/**
 * Definitions for function categories, list presence keywords and product use categories (PUC).
 */
export class ExposureUseDefinitions {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * List function category definitions
   *
   * @remarks
   * Returns function category definition records ordered by id. total is the page size. Traversal
   * is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are
   * not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListFunctionCategoryDefinition(
    request: ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionRequest = {},
    options?: RequestOptions,
  ): ApiPromise<
    FunctionCategoryDefinitionListResponse,
    ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/functional/category-definitions"),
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
        success: { kind: "json", schema: functionCategoryDefinitionListResponseInternalSchema },
        errorFactory: ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionError,
      },
      options,
    );
  }

  /**
   * List list presence keyword definitions
   *
   * @remarks
   * Returns list presence keyword definitions records ordered by id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and
   * sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListListPresenceKeywordDefinition(
    request: ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionRequest = {},
    options?: RequestOptions,
  ): ApiPromise<
    ListPresenceKeywordDefinitionListResponse,
    ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/list-presence/keyword-definitions"),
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
        success: { kind: "json", schema: listPresenceKeywordDefinitionListResponseInternalSchema },
        errorFactory: ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionError,
      },
      options,
    );
  }

  /**
   * List PUC definitions
   *
   * @remarks
   * Returns PUC definitions records ordered by id. total is the page size. Traversal is not a
   * snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not
   * supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureUseDefinitions.ExposureListPucDefinitionError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListPucDefinition(
    request: ExposureUseDefinitions.ExposureListPucDefinitionRequest = {},
    options?: RequestOptions,
  ): ApiPromise<PucDefinitionListResponse, ExposureUseDefinitions.ExposureListPucDefinitionError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/puc-definitions"),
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
        success: { kind: "json", schema: pucDefinitionListResponseInternalSchema },
        errorFactory: ExposureUseDefinitions.ExposureListPucDefinitionError,
      },
      options,
    );
  }

  /**
   * Search function category definitions by function category
   *
   * @remarks
   * Returns function category definition records for a given function category value.
   *
   * @returns Search result wrapper with data, total, and suggestions. Empty matches return data=[].
   *
   * @throws {@link
   * ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError} when
   * the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchFunctionCategoryDefinitionByFunctionCategory(
    request: ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest,
    options?: RequestOptions,
  ): ApiPromise<
    FunctionCategoryDefinitionDetailSearchResponse,
    ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/exposure/use/functional/category-definitions/search/by-function-category/{functionCategory}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "functionCategory", value: request.functionCategory, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: functionCategoryDefinitionDetailSearchResponseSchema },
        errorFactory: ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError,
      },
      options,
    );
  }

  /**
   * Search list presence keyword definitions by keyword
   *
   * @remarks
   * Returns list presence keyword definition records for a given list presence keyword value (exact
   * match).
   *
   * @returns Search result wrapper with data, total, and suggestions. Empty matches return data=[].
   *
   * @throws {@link
   * ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchListPresenceKeywordDefinitionByKeyword(
    request: ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ListPresenceKeywordDefinitionDetailSearchResponse,
    ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/exposure/use/list-presence/keyword-definitions/search/by-keyword/{keyword}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "keyword", value: request.keyword, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: listPresenceKeywordDefinitionDetailSearchResponseSchema },
        errorFactory: ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordError,
      },
      options,
    );
  }

  /**
   * Search PUC definitions by short name
   *
   * @remarks
   * Returns PUC definition records for a given PUC short name value (exact match, uses index).
   *
   * @returns Search result wrapper with data, total, and suggestions. Empty matches return data=[].
   *
   * @throws {@link ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchPucDefinitionByPucShort(
    request: ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortRequest,
    options?: RequestOptions,
  ): ApiPromise<
    PucDefinitionDetailSearchResponse,
    ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/puc-definitions/search/by-puc-short/{pucShort}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "pucShort", value: request.pucShort, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: pucDefinitionDetailSearchResponseSchema },
        errorFactory: ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortError,
      },
      options,
    );
  }
}

export namespace ExposureUseDefinitions {
  export type ExposureListFunctionCategoryDefinitionRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListFunctionCategoryDefinitionRequestSchema: Schema<ExposureListFunctionCategoryDefinitionRequest> =
    s.lazySchema(() =>
      s.object<ExposureListFunctionCategoryDefinitionRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListFunctionCategoryDefinitionError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListFunctionCategoryDefinitionError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListListPresenceKeywordDefinitionRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListListPresenceKeywordDefinitionRequestSchema: Schema<ExposureListListPresenceKeywordDefinitionRequest> =
    s.lazySchema(() =>
      s.object<ExposureListListPresenceKeywordDefinitionRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListListPresenceKeywordDefinitionError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListListPresenceKeywordDefinitionError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListPucDefinitionRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListPucDefinitionRequestSchema: Schema<ExposureListPucDefinitionRequest> =
    s.lazySchema(() =>
      s.object<ExposureListPucDefinitionRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListPucDefinitionError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListPucDefinitionError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest = {
    /** The chemical function category to search for */
    functionCategory: string;
  };

  export class ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchListPresenceKeywordDefinitionByKeywordRequest = {
    /** The list presence keyword to search for (exact match) */
    keyword: string;
  };

  export class ExposureSearchListPresenceKeywordDefinitionByKeywordError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchListPresenceKeywordDefinitionByKeywordError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchPucDefinitionByPucShortRequest = {
    /** The PUC short name to search for (exact match) */
    pucShort: string;
  };

  export class ExposureSearchPucDefinitionByPucShortError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchPucDefinitionByPucShortError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
