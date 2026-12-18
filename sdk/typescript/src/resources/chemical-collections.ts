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
  chemicalCollectionByIdRequestSchema,
  type ChemicalCollectionByIdRequest,
} from "../models/chemical-collection-by-id-request.js";
import {
  chemicalCollectionByNameRequestSchema,
  type ChemicalCollectionByNameRequest,
} from "../models/chemical-collection-by-name-request.js";
import {
  chemicalCollectionFullResponseSchema,
  type ChemicalCollectionFullResponse,
} from "../models/chemical-collection-full-response.js";
import {
  collectionCatalogProjectionSchema,
  type CollectionCatalogProjection,
} from "../models/collection-catalog-projection.js";
import {
  collectionChemicalByCichemProjectionSchema,
  type CollectionChemicalByCichemProjection,
} from "../models/collection-chemical-by-cichem-projection.js";
import {
  collectionChemicalByCollectionProjectionSchema,
  type CollectionChemicalByCollectionProjection,
} from "../models/collection-chemical-by-collection-projection.js";
import {
  collectionChemicalIntegrateRequestSchema,
  type CollectionChemicalIntegrateRequest,
} from "../models/collection-chemical-integrate-request.js";
import {
  collectionChemicalIntegrateResponseSchema,
  type CollectionChemicalIntegrateResponse,
} from "../models/collection-chemical-integrate-response.js";
import {
  collectionChemicalListResponseInternalSchema,
  type CollectionChemicalListResponse,
} from "../models/collection-chemical-list-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  chemicalCollectionsResponseInternalSchema,
  type ChemicalCollectionsResponse,
} from "../models/unions/chemical-collections-response.js";
import {
  collectionChemicalByCichemResponseSchema,
  type CollectionChemicalByCichemResponse,
} from "../models/unions/collection-chemical-by-cichem-response.js";
import {
  collectionChemicalByCollectionResponseSchema,
  type CollectionChemicalByCollectionResponse,
} from "../models/unions/collection-chemical-by-collection-response.js";
import type { Servers } from "../servers.js";

/**
 * Chemical collections catalog and collection-to-chemical lookups.
 */
export class ChemicalCollections {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Search collection by collection id using request body
   *
   * @remarks
   * Returns one collection by the public collection identifier stored in collection_id from the
   * request body. Individual collection responses expose the table primary key as id and
   * collection_id as collectionId. Returns all columns.
   *
   * @returns Lookup result. Returns 200 with an empty body if no record exists for the id.
   *
   * @throws {@link ChemicalCollections.ChemicalBatchSearchCollectionByIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalBatchSearchCollectionById(
    request: ChemicalCollections.ChemicalBatchSearchCollectionByIdRequest,
    options?: RequestOptions,
  ): ApiPromise<ChemicalCollectionFullResponse, ChemicalCollections.ChemicalBatchSearchCollectionByIdError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/chemical/collections/search/by-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: chemicalCollectionByIdRequestSchema },
      },
      {
        success: { kind: "json", schema: chemicalCollectionFullResponseSchema },
        errorFactory: ChemicalCollections.ChemicalBatchSearchCollectionByIdError,
      },
      options,
    );
  }

  /**
   * Search collection by name using request body
   *
   * @remarks
   * Returns one collection by name from request body. Individual collection responses expose the
   * table primary key as id and collection_id as collectionId. Returns all columns.
   *
   * @returns Lookup result. Returns 200 with an empty body if no record exists for the name.
   *
   * @throws {@link ChemicalCollections.ChemicalBatchSearchCollectionByNameError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalBatchSearchCollectionByName(
    request: ChemicalCollections.ChemicalBatchSearchCollectionByNameRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ChemicalCollectionFullResponse,
    ChemicalCollections.ChemicalBatchSearchCollectionByNameError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/chemical/collections/search/by-name"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: chemicalCollectionByNameRequestSchema },
      },
      {
        success: { kind: "json", schema: chemicalCollectionFullResponseSchema },
        errorFactory: ChemicalCollections.ChemicalBatchSearchCollectionByNameError,
      },
      options,
    );
  }

  /**
   * Integrate chemicals across collection groups
   *
   * @remarks
   * Returns chemicals from the union of collection ids within each group and the intersection
   * across groups. Supports up to three groups and five collection ids per group. Empty groups are
   * ignored; zero effective groups and no matches return an empty array.
   *
   * @returns Matching chemical identity rows. Returns an empty array when no effective groups or no
   * rows match.
   *
   * @throws {@link
   * ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalBatchSearchCollectionChemicalByCollectionGroups(
    request: ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest,
    options?: RequestOptions,
  ): ApiPromise<
    CollectionChemicalIntegrateResponse[],
    ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/chemical/collection/chemicals/integrate"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: collectionChemicalIntegrateRequestSchema },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => collectionChemicalIntegrateResponseSchema)) },
        errorFactory: ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsError,
      },
      options,
    );
  }

  /**
   * Search collection by collection id
   *
   * @remarks
   * Returns one collection by the public collection identifier stored in collection_id. Individual
   * collection responses expose the table primary key as id and collection_id as collectionId.
   * Returns all columns.
   *
   * @returns Lookup result. Returns 200 with an empty body if no record exists for the id.
   *
   * @throws {@link ChemicalCollections.ChemicalGetCollectionByIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalGetCollectionById(
    request: ChemicalCollections.ChemicalGetCollectionByIdRequest,
    options?: RequestOptions,
  ): ApiPromise<ChemicalCollectionFullResponse, ChemicalCollections.ChemicalGetCollectionByIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/collections/search/by-id/{id}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "id", value: request.id, schema: s.int() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: chemicalCollectionFullResponseSchema },
        errorFactory: ChemicalCollections.ChemicalGetCollectionByIdError,
      },
      options,
    );
  }

  /**
   * Get collection catalog
   *
   * @remarks
   * Individual collection responses expose the table primary key as id and collection_id as
   * collectionId. Without projection, returns a keyset page ordered by internal id, with total
   * equal to the page size. This replaces the former default unpaginated array; use projection=full
   * for the previous behavior. Traversal is not a snapshot. page, size and sort are not supported
   * on the paginated branch. With an explicit projection, returns the existing unpaginated
   * projection array; pagination parameters are ignored. Aggregate histogram projections are
   * summaries and do not expose collection identifiers.
   *
   * @returns Paginated object without projection, or unpaginated array with projection.
   *
   * @throws {@link ChemicalCollections.ChemicalListCollectionError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalListCollection(
    request: ChemicalCollections.ChemicalListCollectionRequest = {},
    options?: RequestOptions,
  ): ApiPromise<ChemicalCollectionsResponse, ChemicalCollections.ChemicalListCollectionError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/collections"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => collectionCatalogProjectionSchema)),
          },
          { name: "limit", value: request.limit, schema: s.defaulted(s.int(), 1000) },
          { name: "nextCursor", value: request.nextCursor, schema: s.optional(s.string()) },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: chemicalCollectionsResponseInternalSchema },
        errorFactory: ChemicalCollections.ChemicalListCollectionError,
      },
      options,
    );
  }

  /**
   * List collection-chemical links
   *
   * @remarks
   * Returns link records ordered by internal id. total is the page size. Traversal is not a
   * snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not
   * supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ChemicalCollections.ChemicalListCollectionChemicalError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalListCollectionChemical(
    request: ChemicalCollections.ChemicalListCollectionChemicalRequest = {},
    options?: RequestOptions,
  ): ApiPromise<CollectionChemicalListResponse, ChemicalCollections.ChemicalListCollectionChemicalError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/collection/chemicals"),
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
        success: { kind: "json", schema: collectionChemicalListResponseInternalSchema },
        errorFactory: ChemicalCollections.ChemicalListCollectionChemicalError,
      },
      options,
    );
  }

  /**
   * Search collection by name
   *
   * @remarks
   * Returns one collection by name. Individual collection responses expose the table primary key as
   * id and collection_id as collectionId. Returns all columns.
   *
   * @returns Lookup result. Returns 200 with an empty body if no record exists for the name.
   *
   * @throws {@link ChemicalCollections.ChemicalSearchCollectionByNameError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalSearchCollectionByName(
    request: ChemicalCollections.ChemicalSearchCollectionByNameRequest,
    options?: RequestOptions,
  ): ApiPromise<ChemicalCollectionFullResponse, ChemicalCollections.ChemicalSearchCollectionByNameError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/collections/search/by-name/{name}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "name", value: request.name, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: chemicalCollectionFullResponseSchema },
        errorFactory: ChemicalCollections.ChemicalSearchCollectionByNameError,
      },
      options,
    );
  }

  /**
   * Search collection chemicals by cichem id
   *
   * @remarks
   * Returns all link rows for a cichem id. Projection controls response shape: full (link row
   * columns), chemicaldetails (link row columns plus chemical details fields),
   * cipher-chm-cols/cipher-exp-cols/cipher-hzd-cols/cipher-tk-cols
   * (Chemistry/Exposure/Hazard/TK-cipher collections containing the chemical with domain-type tag
   * names aggregated into collectionTypes), or
   * cipher-chm-cols-histo/cipher-exp-cols-histo/cipher-hzd-cols-histo/cipher-tk-cols-histo
   * (histogram of domain tag names across the corresponding cipher collections containing the
   * chemical, plus an Unspecified bucket for collections with no domain tag).
   *
   * @returns Lookup result. Returns 200 with an empty array when no rows match.
   *
   * @throws {@link ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalSearchCollectionChemicalByCichemId(
    request: ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    CollectionChemicalByCichemResponse[],
    ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/collection/chemicals/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => collectionChemicalByCichemProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => collectionChemicalByCichemResponseSchema)) },
        errorFactory: ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdError,
      },
      options,
    );
  }

  /**
   * Search collection chemicals by collection id
   *
   * @remarks
   * Returns all link rows for a collection id. Projection controls response shape: full (link row
   * columns) or chemicaldetails (link row columns plus chemical identifier fields).
   *
   * @returns Lookup result. Returns 200 with an empty array when no rows match.
   *
   * @throws {@link ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdError} when
   * the API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalSearchCollectionChemicalByCollectionId(
    request: ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    CollectionChemicalByCollectionResponse[],
    ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default(
          "/chemical/collection/chemicals/search/by-collection-id/{collectionId}",
        ),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "collectionId", value: request.collectionId, schema: s.int() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => collectionChemicalByCollectionProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: {
          kind: "json",
          schema: s.array(s.lazy(() => collectionChemicalByCollectionResponseSchema)),
        },
        errorFactory: ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdError,
      },
      options,
    );
  }
}

export namespace ChemicalCollections {
  export type ChemicalBatchSearchCollectionByIdRequest = {
    /** By-id search request using the public collection_id value. */
    body: ChemicalCollectionByIdRequest;
  };

  export class ChemicalBatchSearchCollectionByIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalBatchSearchCollectionByIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ChemicalBatchSearchCollectionByNameRequest = {
    /** By-name search request. */
    body: ChemicalCollectionByNameRequest;
  };

  export class ChemicalBatchSearchCollectionByNameError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalBatchSearchCollectionByNameError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest = {
    /**
     * Collection groups. Collection ids are unioned within each group and the resulting groups are
     * intersected.
     */
    body: CollectionChemicalIntegrateRequest;
  };

  export class ChemicalBatchSearchCollectionChemicalByCollectionGroupsError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalBatchSearchCollectionChemicalByCollectionGroupsError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ChemicalGetCollectionByIdRequest = {
    /** Public collection identifier backed by the collection_id column */
    id: number;
  };

  export class ChemicalGetCollectionByIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalGetCollectionByIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ChemicalListCollectionRequest = {
    /**
     * Case-insensitive response projection. Allowed values: standard, full, cipher-chm-cols-histo,
     * cipher-chm-cols, cipher-exp-cols, cipher-exp-cols-histo, cipher-exp-thmb,
     * cipher-hzd-cols-histo, cipher-hzd-cols, cipher-hzd-thmb, cipher-tk-cols-histo,
     * cipher-tk-cols, cipher-tk-thmb.
     */
    projection?: CollectionCatalogProjection;
    /** List branch only: maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** List branch only: opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const chemicalListCollectionRequestSchema: Schema<ChemicalListCollectionRequest> = s.lazySchema(() =>
    s.object<ChemicalListCollectionRequest>({
      projection: s.optional(s.lazy(() => collectionCatalogProjectionSchema)),
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class ChemicalListCollectionError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalListCollectionError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ChemicalListCollectionChemicalRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const chemicalListCollectionChemicalRequestSchema: Schema<ChemicalListCollectionChemicalRequest> =
    s.lazySchema(() =>
      s.object<ChemicalListCollectionChemicalRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
    );

  export class ChemicalListCollectionChemicalError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalListCollectionChemicalError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ChemicalSearchCollectionByNameRequest = {
    /** Collection name */
    name: string;
  };

  export class ChemicalSearchCollectionByNameError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalSearchCollectionByNameError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ChemicalSearchCollectionChemicalByCichemIdRequest = {
    /** Chemical cichem id */
    cichemId: string;
    /**
     * Case-insensitive response projection. Allowed values: full, chemicaldetails, cipher-chm-cols,
     * cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols,
     * cipher-hzd-cols-histo, cipher-tk-cols, cipher-tk-cols-histo.
     */
    projection?: CollectionChemicalByCichemProjection;
  };

  export class ChemicalSearchCollectionChemicalByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalSearchCollectionChemicalByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ChemicalSearchCollectionChemicalByCollectionIdRequest = {
    /** Collection id */
    collectionId: number;
    /** Case-insensitive response projection. Allowed values: full, chemicaldetails. */
    projection?: CollectionChemicalByCollectionProjection;
  };

  export class ChemicalSearchCollectionChemicalByCollectionIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalSearchCollectionChemicalByCollectionIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
