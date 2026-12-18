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
  listPresenceBatchRequestInternalSchema,
  type ListPresenceBatchRequest,
} from "../models/list-presence-batch-request.js";
import {
  listPresenceFullSearchResponseSchema,
  type ListPresenceFullSearchResponse,
} from "../models/list-presence-full-search-response.js";
import {
  listPresenceListResponseInternalSchema,
  type ListPresenceListResponse,
} from "../models/list-presence-list-response.js";
import { listPresenceResponseSchema, type ListPresenceResponse } from "../models/list-presence-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import type { Servers } from "../servers.js";

/**
 * List presence data for chemicals.
 */
export class ExposureListPresence {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search list presence data by cichem_id
   *
   * @remarks
   * Returns list presence data records for a batch of Chemical Insights Chemical Identifiers.
   *
   * @returns Search result wrapper with data, total, and suggestions
   *
   * @throws {@link ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdError} when the
   * API answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureBatchSearchListPresenceByCichemId(
    request: ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ListPresenceFullSearchResponse,
    ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/exposure/use/list-presence/search/by-cichem-id"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: listPresenceBatchRequestInternalSchema },
      },
      {
        success: { kind: "json", schema: listPresenceFullSearchResponseSchema },
        errorFactory: ExposureListPresence.ExposureBatchSearchListPresenceByCichemIdError,
      },
      options,
    );
  }

  /**
   * List list presence records
   *
   * @remarks
   * Returns full list presence records ordered by cichem_id and id. total is the page size.
   * Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and
   * sort are not supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ExposureListPresence.ExposureListListPresenceError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListListPresence(
    request: ExposureListPresence.ExposureListListPresenceRequest = {},
    options?: RequestOptions,
  ): ApiPromise<ListPresenceListResponse, ExposureListPresence.ExposureListListPresenceError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/list-presence"),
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
        success: { kind: "json", schema: listPresenceListResponseInternalSchema },
        errorFactory: ExposureListPresence.ExposureListListPresenceError,
      },
      options,
    );
  }

  /**
   * Search list presence data by CIChem ID
   *
   * @remarks
   * Returns list presence data for a given Chemical Insights Registry of Chemicals Identifier.
   *
   * @returns Search results. Returns 200 with empty array if no records exist for the CIChem ID.
   *
   * @throws {@link ExposureListPresence.ExposureSearchListPresenceByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchListPresenceByCichemId(
    request: ExposureListPresence.ExposureSearchListPresenceByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<ListPresenceResponse, ExposureListPresence.ExposureSearchListPresenceByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/list-presence/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: listPresenceResponseSchema },
        errorFactory: ExposureListPresence.ExposureSearchListPresenceByCichemIdError,
      },
      options,
    );
  }
}

export namespace ExposureListPresence {
  export type ExposureBatchSearchListPresenceByCichemIdRequest = {
    /** Batch lookup request by cichem_id values */
    body: ListPresenceBatchRequest;
  };

  export class ExposureBatchSearchListPresenceByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureBatchSearchListPresenceByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureListListPresenceRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const exposureListListPresenceRequestSchema: Schema<ExposureListListPresenceRequest> = s.lazySchema(
    () =>
      s.object<ExposureListListPresenceRequest>({
        limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
        nextCursor: s.optional(s.string()),
      }),
  );

  export class ExposureListListPresenceError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListListPresenceError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchListPresenceByCichemIdRequest = {
    /** Chemical Insights Registry of Chemicals Identifier */
    cichemId: string;
  };

  export class ExposureSearchListPresenceByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchListPresenceByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
