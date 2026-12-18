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
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  productCategoryBatchRequestInternalSchema,
  type ProductCategoryBatchRequest,
} from "../models/product-category-batch-request.js";
import {
  productCategoryFullSearchResponseSchema,
  type ProductCategoryFullSearchResponse,
} from "../models/product-category-full-search-response.js";
import {
  productCategoryListResponseInternalSchema,
  type ProductCategoryListResponse,
} from "../models/product-category-list-response.js";
import {
  productCategoryResponseSchema,
  type ProductCategoryResponse,
} from "../models/product-category-response.js";
import {
  productCompositionBatchRequestInternalSchema,
  type ProductCompositionBatchRequest,
} from "../models/product-composition-batch-request.js";
import {
  productCompositionFullSearchResponseSchema,
  type ProductCompositionFullSearchResponse,
} from "../models/product-composition-full-search-response.js";
import {
  productCompositionListResponseInternalSchema,
  type ProductCompositionListResponse,
} from "../models/product-composition-list-response.js";
import {
  productCompositionResponseSchema,
  type ProductCompositionResponse,
} from "../models/product-composition-response.js";
import type { Servers } from "../servers.js";

/**
 * Product categories and product composition.
 */
export class ExposureProducts {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search product categories by cichem_id
   *
   * @remarks
   * Returns product category records for a batch of Chemical Insights Chemical Identifiers.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchProductCategoryByCichemId(
    request: ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ProductCategoryFullSearchResponse,
    ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/use/product/category/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: productCategoryBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: productCategoryFullSearchResponseSchema },
        errorFactory: ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdError,
      },
      options,
    );
  }

  /**
   * Batch search product compositions by cichem_id
   *
   * @remarks
   * Returns product composition records for a batch of Chemical Insights Chemical Identifiers.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchProductCompositionByCichemId(
    request: ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ProductCompositionFullSearchResponse,
    ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/use/product/composition/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: productCompositionBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: productCompositionFullSearchResponseSchema },
        errorFactory: ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdError,
      },
      options,
    );
  }

  /**
   * List product category records
   *
   * @remarks
   * Returns full product category records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and
   * sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureProducts.ExposureListProductCategoryError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListProductCategory(
    request: ExposureProducts.ExposureListProductCategoryRequest = {},
    options?: RequestOptions,
  ): ApiPromise<ProductCategoryListResponse, ExposureProducts.ExposureListProductCategoryError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/product/category"),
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
        success: { kind: "json", schema: productCategoryListResponseInternalSchema },
        errorFactory: ExposureProducts.ExposureListProductCategoryError,
      },
      options,
    );
  }

  /**
   * List product composition records
   *
   * @remarks
   * Returns full product composition records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and
   * sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureProducts.ExposureListProductCompositionError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListProductComposition(
    request: ExposureProducts.ExposureListProductCompositionRequest = {},
    options?: RequestOptions,
  ): ApiPromise<ProductCompositionListResponse, ExposureProducts.ExposureListProductCompositionError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/product/composition"),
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
        success: { kind: "json", schema: productCompositionListResponseInternalSchema },
        errorFactory: ExposureProducts.ExposureListProductCompositionError,
      },
      options,
    );
  }

  /**
   * Search product categories by CIChem ID
   *
   * @remarks
   * Returns product categories for a given Chemical Insights Registry of Chemicals Identifier.
   *
   * @returns Search results. Returns 200 with empty array if no records exist for the CIChem ID.
   *
   * @throws {@link ExposureProducts.ExposureSearchProductCategoryByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchProductCategoryByCichemId(
    request: ExposureProducts.ExposureSearchProductCategoryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<ProductCategoryResponse, ExposureProducts.ExposureSearchProductCategoryByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/product/category/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: productCategoryResponseSchema },
        errorFactory: ExposureProducts.ExposureSearchProductCategoryByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search product compositions by CIChem ID
   *
   * @remarks
   * Returns product compositions for a given Chemical Insights Registry of Chemicals Identifier.
   *
   * @returns Search results. Returns 200 with empty array if no records exist for the CIChem ID.
   *
   * @throws {@link ExposureProducts.ExposureSearchProductCompositionByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchProductCompositionByCichemId(
    request: ExposureProducts.ExposureSearchProductCompositionByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ProductCompositionResponse,
    ExposureProducts.ExposureSearchProductCompositionByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/exposure/use/product/composition/search/by-cichem-id/{cichemId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: productCompositionResponseSchema },
        errorFactory: ExposureProducts.ExposureSearchProductCompositionByCichemIdError,
      },
      options,
    );
  }
}

export namespace ExposureProducts {
  export type ExposureBatchSearchProductCategoryByCichemIdRequest = {
    /** Batch lookup request by cichem_id values */
    body: ProductCategoryBatchRequest;
  };

  export class ExposureBatchSearchProductCategoryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchProductCategoryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureBatchSearchProductCompositionByCichemIdRequest = {
    /** Batch lookup request by cichem_id values */
    body: ProductCompositionBatchRequest;
  };

  export class ExposureBatchSearchProductCompositionByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchProductCompositionByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListProductCategoryRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListProductCategoryRequestSchema: Schema<ExposureListProductCategoryRequest> =
    s.lazySchema(() =>
      s.object<ExposureListProductCategoryRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListProductCategoryError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListProductCategoryError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListProductCompositionRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListProductCompositionRequestSchema: Schema<ExposureListProductCompositionRequest> =
    s.lazySchema(() =>
      s.object<ExposureListProductCompositionRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ExposureListProductCompositionError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListProductCompositionError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchProductCategoryByCichemIdRequest = {
    /** Chemical Insights Registry of Chemicals Identifier */
    cichemId: string;
  };

  export class ExposureSearchProductCategoryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchProductCategoryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchProductCompositionByCichemIdRequest = {
    /** Chemical Insights Registry of Chemicals Identifier */
    cichemId: string;
  };

  export class ExposureSearchProductCompositionByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchProductCompositionByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
