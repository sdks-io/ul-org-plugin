import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Per-substance x assay-list combined mc + sc summary (full outer join). */
export type BioactivitySummaryAssayListResponse = {
  /** Surrogate bigint row key for this materialized view (ROW_NUMBER) */
  id: number;
  /** CIChem checksum chemical identifier used to join to CIRI chemical records */
  cichemId: string;
  /** DSSTox substance identifier (DTXSID) for the tested chemical */
  dsstoxSubstanceId?: string | null;
  /** invitrodb assay list (collection) id */
  assayListId?: number | null;
  /** Assay collection (list) name */
  assayListName?: string | null;
  /** Count of mc endpoints active for the chemical (in the collection) */
  nAssayEndpointsActive?: number | null;
  /** Count of mc endpoints tested for the chemical (in the collection) */
  nAssayEndpointsTested?: number | null;
  /** Number of assay endpoints defined in the collection */
  nAssayEndpointsInList?: number | null;
  /** Percent of tested mc endpoints active: active/tested x 100 */
  pctAssayEndpointsActive?: number | null;
  /** Percent of collection endpoints screened (mc): tested/in_list x 100 */
  pctScreened?: number | null;
  /** Minimum AC50 among active mc endpoints (uM) */
  minAc50Active?: number | null;
  /** Maximum AC50 among active mc endpoints (uM) */
  maxAc50Active?: number | null;
  /** AC50 range as text min - max at 2 significant figures (uM) */
  rangeAc50?: string | null;
  /** Median AC50 among active mc endpoints, 2 significant figures (uM) */
  medianAc50?: number | null;
  /** Count of sc endpoints active for the chemical (in the collection) */
  nAssayEndpointsActiveSc?: number | null;
  /** Count of sc endpoints tested for the chemical (in the collection) */
  nAssayEndpointsTestedSc?: number | null;
  /** Percent of tested sc endpoints active: active/tested x 100 */
  pctAssayEndpointsActiveSc?: number | null;
  /** Percent of collection endpoints screened (sc): tested/in_list x 100 */
  pctScreenedSc?: number | null;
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

export const bioactivitySummaryAssayListResponseSchema: Schema<BioactivitySummaryAssayListResponse> =
  s.object<BioactivitySummaryAssayListResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      dsstoxSubstanceId: s.optionalNullable(s.string()),
      assayListId: s.optionalNullable(s.int()),
      assayListName: s.optionalNullable(s.string()),
      nAssayEndpointsActive: s.optionalNullable(s.int()),
      nAssayEndpointsTested: s.optionalNullable(s.int()),
      nAssayEndpointsInList: s.optionalNullable(s.int()),
      pctAssayEndpointsActive: s.optionalNullable(s.float64()),
      pctScreened: s.optionalNullable(s.float64()),
      minAc50Active: s.optionalNullable(s.float64()),
      maxAc50Active: s.optionalNullable(s.float64()),
      rangeAc50: s.optionalNullable(s.string()),
      medianAc50: s.optionalNullable(s.float64()),
      nAssayEndpointsActiveSc: s.optionalNullable(s.int()),
      nAssayEndpointsTestedSc: s.optionalNullable(s.int()),
      pctAssayEndpointsActiveSc: s.optionalNullable(s.float64()),
      pctScreenedSc: s.optionalNullable(s.float64()),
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
