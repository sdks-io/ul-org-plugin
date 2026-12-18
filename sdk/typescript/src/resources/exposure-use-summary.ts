import type { AuthSchemes } from "../auth-schemes.js";
import { ApiError, type Declared, type Undeclared } from "../core/api-error.js";
import type { ApiPromise } from "../core/api-promise.js";
import type { RequestOptions } from "../core/api-request.js";
import { anyAuth } from "../core/auth/schemes.js";
import type { RawClient } from "../core/raw-client.js";
import type { ErrorDecoders } from "../core/response-decoder.js";
import * as s from "../core/validation/index.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import { useSummaryResponseSchema, type UseSummaryResponse } from "../models/use-summary-response.js";
import type { Servers } from "../servers.js";

/**
 * Use data summaries.
 */
export class ExposureUseSummary {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Get exposure-use executive summary by CIChem ID
   *
   * @remarks
   * Returns an executive summary of exposure-use data for a given Chemical Insights Registry of
   * Chemicals Identifier. The summary includes aggregated counts across multiple data sources:
   * - Product Use Categories
   * - CDR Consumer Categories
   * - CDR NAICS Codes
   * - Products
   * - Reported Functions
   * - Predicted Functions (probability > 0.9)
   * - List Presence Keywords
   *
   * Results are ordered by display_order for consistent UI presentation.
   *
   * @returns Executive summary statistics. Returns 200 with an array of category counts (may
   * include zero counts).
   *
   * @throws {@link ExposureUseSummary.ExposureSearchUseSummaryByCichemIdError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  exposureSearchUseSummaryByCichemId(
    request: ExposureUseSummary.ExposureSearchUseSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<UseSummaryResponse[], ExposureUseSummary.ExposureSearchUseSummaryByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/exposure/use/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => useSummaryResponseSchema)) },
        errorFactory: ExposureUseSummary.ExposureSearchUseSummaryByCichemIdError,
      },
      options,
    );
  }
}

export namespace ExposureUseSummary {
  export type ExposureSearchUseSummaryByCichemIdRequest = {
    /** Chemical Insights Registry of Chemicals Identifier */
    cichemId: string;
  };

  export class ExposureSearchUseSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ExposureSearchUseSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
