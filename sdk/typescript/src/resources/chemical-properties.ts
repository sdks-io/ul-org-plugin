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
  chemicalPropertiesProjectionSchema,
  type ChemicalPropertiesProjection,
} from "../models/chemical-properties-projection.js";
import {
  chemicalPropertyListResponseInternalSchema,
  type ChemicalPropertyListResponse,
} from "../models/chemical-property-list-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  chemicalPropertyProjectionResponseSchema,
  type ChemicalPropertyProjectionResponse,
} from "../models/unions/chemical-property-projection-response.js";
import type { Servers } from "../servers.js";

/**
 * Chemical property records for a chemical.
 */
export class ChemicalProperties {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * List raw chemical properties
   *
   * @remarks
   * Returns raw records ordered by cichem_id and id. total is the page size. Traversal is not a
   * snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not
   * supported.
   *
   * @returns Page of records; nextCursor is null on the last page
   *
   * @throws {@link ChemicalProperties.ChemicalListPropertyError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalListProperty(
    request: ChemicalProperties.ChemicalListPropertyRequest = {},
    options?: RequestOptions,
  ): ApiPromise<ChemicalPropertyListResponse, ChemicalProperties.ChemicalListPropertyError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/properties"),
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
        success: { kind: "json", schema: chemicalPropertyListResponseInternalSchema },
        errorFactory: ChemicalProperties.ChemicalListPropertyError,
      },
      options,
    );
  }

  /**
   * Get chemical properties by cichem_id
   *
   * @remarks
   * Returns the raw property records for the cichem_id when no projection is supplied. If
   * projection=cipher-chem-props, returns grouped aggregate rows for each property name. Empty list
   * when no records are found.
   *
   * @returns Raw records or grouped aggregate response for the given cichem_id.
   *
   * @throws {@link ChemicalProperties.ChemicalSearchPropertyByCichemIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalSearchPropertyByCichemId(
    request: ChemicalProperties.ChemicalSearchPropertyByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ChemicalPropertyProjectionResponse[],
    ChemicalProperties.ChemicalSearchPropertyByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/properties/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [
          {
            name: "projection",
            value: request.projection,
            schema: s.optional(s.lazy(() => chemicalPropertiesProjectionSchema)),
          },
        ],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => chemicalPropertyProjectionResponseSchema)) },
        errorFactory: ChemicalProperties.ChemicalSearchPropertyByCichemIdError,
      },
      options,
    );
  }
}

export namespace ChemicalProperties {
  export type ChemicalListPropertyRequest = {
    /** Maximum records per page (1–10000; default 1000) @default 1000 */
    limit?: number;
    /** Opaque cursor returned by the preceding page */
    nextCursor?: string;
  };

  export const chemicalListPropertyRequestSchema: Schema<ChemicalListPropertyRequest> = s.lazySchema(() =>
    s.object<ChemicalListPropertyRequest>({
      limit: s.defaulted(s.int().check(s.gte(1), s.lte(10000)), 1000),
      nextCursor: s.optional(s.string()),
    }),
  );

  export class ChemicalListPropertyError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalListPropertyError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ChemicalSearchPropertyByCichemIdRequest = {
    /** Chemical identifier (cichem_id) */
    cichemId: string;
    /**
     * Case-insensitive optional projection. Allowed value: cipher-chem-props. If omitted, the raw
     * rows are returned.
     */
    projection?: ChemicalPropertiesProjection;
  };

  export class ChemicalSearchPropertyByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalSearchPropertyByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
