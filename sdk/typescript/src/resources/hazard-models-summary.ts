import type { AuthSchemes } from "../auth-schemes.js";
import { ApiError, type Declared, type Undeclared } from "../core/api-error.js";
import type { ApiPromise } from "../core/api-promise.js";
import type { RequestOptions } from "../core/api-request.js";
import { anyAuth } from "../core/auth/schemes.js";
import type { RawClient } from "../core/raw-client.js";
import type { ErrorDecoders } from "../core/response-decoder.js";
import * as s from "../core/validation/index.js";
import {
  modelsExecSummaryResponseInternalSchema,
  type ModelsExecSummaryResponse,
} from "../models/models-exec-summary-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import type { Servers } from "../servers.js";

/**
 * Executive summary of hazard model data availability.
 */
export class HazardModelsSummary {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Search hazard models executive summary by CIChem ID
   *
   * @remarks
   * Returns a fixed-shape executive summary (always 5 rows) indicating data presence and result
   * classification for the following hazard models: ToxCast AR pathway model 2017, ToxCast ER
   * pathway model 2017, OPERA COMPARA, OPERA CERAPP, and OPERA CATMoS. Each row's 'present' is 1
   * when a positive (bioactivity models) or reliable (structure-based models) result is found,
   * otherwise 0.
   *
   * @returns Hazard models executive summary (always returns 5 rows)
   *
   * @throws {@link HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdError} when the API
   * answers with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  hazardSearchModelsExecSummaryByCichemId(
    request: HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<
    ModelsExecSummaryResponse[],
    HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdError
  > {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/hazard/models/exec-summary/search/by-cichem-id/{cichemId}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => modelsExecSummaryResponseInternalSchema)) },
        errorFactory: HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdError,
      },
      options,
    );
  }
}

export namespace HazardModelsSummary {
  export type HazardSearchModelsExecSummaryByCichemIdRequest = {
    /** Chemical identifier */
    cichemId: string;
  };

  export class HazardSearchModelsExecSummaryByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<HazardSearchModelsExecSummaryByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}
