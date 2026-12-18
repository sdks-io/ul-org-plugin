import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Cipher targeted-assay executive summary projection: compact per-substance mc/sc endpoint counts
 * and percentages.
 */
export type BioactivitySummaryNavigatorTaExecSumResponse = {
  /** CIChem checksum chemical identifier used to join to CIRI chemical records */
  cichemId: string;
  /** DSSTox substance identifier (DTXSID) for the tested chemical */
  dsstoxSubstanceId?: string | null;
  /** Count of mc endpoints active for the chemical (in the collection) */
  nAssayEndpointsActive?: number | null;
  /** Count of mc endpoints tested for the chemical (in the collection) */
  nAssayEndpointsTested?: number | null;
  /** Percent of tested mc endpoints active: active/tested x 100 */
  pctAssayEndpointsActive?: number | null;
  /** Count of sc endpoints active for the chemical (in the collection) */
  nAssayEndpointsActiveSc?: number | null;
  /** Count of sc endpoints tested for the chemical (in the collection) */
  nAssayEndpointsTestedSc?: number | null;
  /** Percent of tested sc endpoints active: active/tested x 100 */
  pctAssayEndpointsActiveSc?: number | null;
  /** Date the source data were exported from invitrodb/HTTK */
  exportDate: Date;
  /** Version tag of the served data snapshot */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivitySummaryNavigatorTaExecSumResponseSchema: Schema<BioactivitySummaryNavigatorTaExecSumResponse> =
  s.object<BioactivitySummaryNavigatorTaExecSumResponse>(
    {
      cichemId: s.string(),
      dsstoxSubstanceId: s.optionalNullable(s.string()),
      nAssayEndpointsActive: s.optionalNullable(s.int()),
      nAssayEndpointsTested: s.optionalNullable(s.int()),
      pctAssayEndpointsActive: s.optionalNullable(s.float64()),
      nAssayEndpointsActiveSc: s.optionalNullable(s.int()),
      nAssayEndpointsTestedSc: s.optionalNullable(s.int()),
      pctAssayEndpointsActiveSc: s.optionalNullable(s.float64()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
