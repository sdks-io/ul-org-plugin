import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Per-substance x assay-list mc summary: tested/active counts, % active, % screened, AC50
 * range/median.
 */
export type McSummaryAssayListResponse = {
  id: number;
  cichemId: string;
  dsstoxSubstanceId?: string | null;
  assayListId?: number | null;
  assayListName?: string | null;
  nAssayEndpointsActive?: number | null;
  nAssayEndpointsTested?: number | null;
  nAssayEndpointsInList?: number | null;
  pctAssayEndpointsActive?: number | null;
  pctScreened?: number | null;
  minAc50Active?: number | null;
  maxAc50Active?: number | null;
  rangeAc50?: string | null;
  medianAc50?: number | null;
  representativeQuality?: string | null;
  t0?: string | null;
  t4?: string | null;
  stabilityOverTime?: string | null;
  annotation?: string | null;
  flags?: string | null;
  exportDate: Date;
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const mcSummaryAssayListResponseSchema: Schema<McSummaryAssayListResponse> =
  s.object<McSummaryAssayListResponse>(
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
