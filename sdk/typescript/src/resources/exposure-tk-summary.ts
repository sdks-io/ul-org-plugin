import type { AuthSchemes } from "../auth-schemes.js";
import { ApiError, type Declared, type Undeclared } from "../core/api-error.js";
import type { ApiPromise } from "../core/api-promise.js";
import type { RequestOptions } from "../core/api-request.js";
import { anyAuth } from "../core/auth/schemes.js";
import type { RawClient } from "../core/raw-client.js";
import type { ErrorDecoders } from "../core/response-decoder.js";
import * as s from "../core/validation/index.js";
import { httkMetricsResponseSchema, type HttkMetricsResponse } from "../models/httk-metrics-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import {
  tkExecSummaryResponseSchema,
  type TkExecSummaryResponse,
} from "../models/tk-exec-summary-response.js";
import type { Servers } from "../servers.js";

/**
 * Toxicokinetics executive summary of data availability across tables.
 */
export class ExposureTkSummary {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Get HTTK and IVIVE metrics
   *
   * @remarks
   * Returns aggregated metrics across HTTK and IVIVE data including unique chemical counts, in-vivo
   * data (human and animal), and HTTK measurements (measured and predicted).
   *
   * @returns Metrics data retrieved successfully
   *
   * @throws {@link ExposureTkSummary.ExposureListTkExecSummaryError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureListTkExecSummary(
    options?: RequestOptions,
  ): ApiPromise<HttkMetricsResponse[], ExposureTkSummary.ExposureListTkExecSummaryError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/ivive/tk/exec-summary"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => httkMetricsResponseSchema)) },
        errorFactory: ExposureTkSummary.ExposureListTkExecSummaryError,
      },
      options,
    );
  }

  /**
   * Search TK data availability by CiChem ID
   *
   * @remarks
   * Returns a summary of TK data availability for a specific chemical identifier across multiple
   * tables. Checks existence in mv_chemicals, mv_httk, mv_invivo (human), mv_invivo (non-human),
   * and mv_ivive tables.
   *
   * @returns TK data availability summary (always returns 5 rows)
   *
   * @throws {@link ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchTkExecSummaryByCichemId(
    request: ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<TkExecSummaryResponse[], ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/ivive/tk/exec-summary/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => tkExecSummaryResponseSchema)) },
        errorFactory: ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdError,
      },
      options,
    );
  }
}

export namespace ExposureTkSummary {
  export class ExposureListTkExecSummaryError extends ApiError {
    declare readonly payload: Declared<"problemDetail", ProblemDetail> | Undeclared;

    static readonly errors: ErrorDecoders<ExposureListTkExecSummaryError> = [
      { on: 500, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ExposureSearchTkExecSummaryByCichemIdRequest = {
    /** Chemical identifier */
    cichemId: string;
  };

  export class ExposureSearchTkExecSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchTkExecSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
