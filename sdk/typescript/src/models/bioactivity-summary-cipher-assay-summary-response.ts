import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Cipher assay summary projection with chemical-property enrichment for the requested bioactivity
 * summary row.
 */
export type BioactivitySummaryCipherAssaySummaryResponse = {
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
  /** AC50 range as text min - max at 2 significant figures (uM) */
  rangeAc50?: string | null;
  /** Numeric AC50 range: max_ac50_active - min_ac50_active (uM) */
  ac50RangeNum?: number | null;
  /** Median AC50 among active mc endpoints, 2 significant figures (uM) */
  medianAc50?: number | null;
  /** Count of sc endpoints active for the chemical (in the collection) */
  nAssayEndpointsActiveSc?: number | null;
  /** Count of sc endpoints tested for the chemical (in the collection) */
  nAssayEndpointsTestedSc?: number | null;
  /** Percent of tested sc endpoints active: active/tested x 100 */
  pctAssayEndpointsActiveSc?: number | null;
  /** Predicted octanol-water partition coefficient (log Kow) from OPERA */
  logkow?: number | null;
  /** Units for the log Kow measurement */
  logkowUnits?: string | null;
  /** Average molecular mass of the chemical */
  averageMass?: number | null;
  /** Predicted vapor pressure value for the chemical */
  vaporPressure?: number | null;
  /** Units for the vapor pressure measurement */
  vaporPressureUnits?: string | null;
  /** Analytical QC call for the substance sample (pass or caution) */
  representativeQuality?: string | null;
  /** Analytical QC sample purity/stability grade at time 0 */
  t0?: string | null;
  /** Analytical QC sample purity/stability grade at time 4 */
  t4?: string | null;
  /** Analytical QC stability call comparing the t0 and t4 timepoints */
  stabilityOverTime?: string | null;
  /** Free-text analytical QC annotation for the substance */
  annotation?: string | null;
  /** Analytical QC flags for the substance sample */
  flags?: string | null;
  /** Date the source data were exported from invitrodb/HTTK */
  exportDate: Date;
  /** Version tag of the served data snapshot */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivitySummaryCipherAssaySummaryResponseSchema: Schema<BioactivitySummaryCipherAssaySummaryResponse> =
  s.object<BioactivitySummaryCipherAssaySummaryResponse>(
    {
      cichemId: s.string(),
      dsstoxSubstanceId: s.optionalNullable(s.string()),
      nAssayEndpointsActive: s.optionalNullable(s.int()),
      nAssayEndpointsTested: s.optionalNullable(s.int()),
      pctAssayEndpointsActive: s.optionalNullable(s.float64()),
      rangeAc50: s.optionalNullable(s.string()),
      ac50RangeNum: s.optionalNullable(s.float64()),
      medianAc50: s.optionalNullable(s.float64()),
      nAssayEndpointsActiveSc: s.optionalNullable(s.int()),
      nAssayEndpointsTestedSc: s.optionalNullable(s.int()),
      pctAssayEndpointsActiveSc: s.optionalNullable(s.float64()),
      logkow: s.optionalNullable(s.float64()),
      logkowUnits: s.optionalNullable(s.string()),
      averageMass: s.optionalNullable(s.float64()),
      vaporPressure: s.optionalNullable(s.float64()),
      vaporPressureUnits: s.optionalNullable(s.string()),
      representativeQuality: s.optionalNullable(s.string()),
      t0: s.optionalNullable(s.string()),
      t4: s.optionalNullable(s.string()),
      stabilityOverTime: s.optionalNullable(s.string()),
      annotation: s.optionalNullable(s.string()),
      flags: s.optionalNullable(s.string()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
