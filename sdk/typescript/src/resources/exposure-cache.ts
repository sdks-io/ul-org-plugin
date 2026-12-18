import type { AuthSchemes } from "../auth-schemes.js";
import { ApiError, type Declared, type Undeclared } from "../core/api-error.js";
import type { ApiPromise } from "../core/api-promise.js";
import type { RequestOptions } from "../core/api-request.js";
import { anyAuth } from "../core/auth/schemes.js";
import type { RawClient } from "../core/raw-client.js";
import type { ErrorDecoders } from "../core/response-decoder.js";
import * as s from "../core/validation/index.js";
import { cacheStatusResponseSchema, type CacheStatusResponse } from "../models/cache-status-response.js";
import { exposureCardResponseSchema, type ExposureCardResponse } from "../models/exposure-card-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import type { Servers } from "../servers.js";

/**
 * Exposure card snapshot and cache refresh status.
 */
export class ExposureCache {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Get exposure cache statuses
   *
   * @remarks
   * Returns the list of exposure cache names, statuses, and last successful refresh timestamps.
   *
   * @returns Exposure cache status list.
   *
   * @throws {@link ExposureCache.GetExposureCacheStatusesError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  getExposureCacheStatuses(
    options?: RequestOptions,
  ): ApiPromise<CacheStatusResponse[], ExposureCache.GetExposureCacheStatusesError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/caches"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => cacheStatusResponseSchema)) },
        errorFactory: ExposureCache.GetExposureCacheStatusesError,
      },
      options,
    );
  }

  /**
   * Get the exposure card snapshot
   *
   * @remarks
   * Returns the current exposure card cache snapshot with per-source cichemCount and global
   * totalCount values. During refresh the endpoint returns an empty array.
   *
   * @returns Exposure card snapshot. Returns an empty array while the cache is loading or not yet
   * ready.
   *
   * @throws {@link ExposureCache.GetExposureCardSnapshotError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  getExposureCardSnapshot(
    options?: RequestOptions,
  ): ApiPromise<ExposureCardResponse[], ExposureCache.GetExposureCardSnapshotError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => exposureCardResponseSchema)) },
        errorFactory: ExposureCache.GetExposureCardSnapshotError,
      },
      options,
    );
  }
}

export namespace ExposureCache {
  export class GetExposureCacheStatusesError extends ApiError {
    declare readonly payload: Declared<"problemDetail", ProblemDetail> | Undeclared;

    static readonly errors: ErrorDecoders<GetExposureCacheStatusesError> = [
      { on: 500, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export class GetExposureCardSnapshotError extends ApiError {
    declare readonly payload: Declared<"problemDetail", ProblemDetail> | Undeclared;

    static readonly errors: ErrorDecoders<GetExposureCardSnapshotError> = [
      { on: 500, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
