import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Cipher assay-list active endpoint histogram projection: per-substance x assay-list tested/active
 * counts and percent active (mc + sc).
 */
export type BioactivitySummaryAssayListNavigatorLstActiveHistoResponse = {
  cichemId: string;
  dsstoxSubstanceId?: string | null;
  assayListName?: string | null;
  nAssayEndpointsTested?: number | null;
  nAssayEndpointsActive?: number | null;
  pctAssayEndpointsActive?: number | null;
  nAssayEndpointsTestedSc?: number | null;
  nAssayEndpointsActiveSc?: number | null;
  pctAssayEndpointsActiveSc?: number | null;
  exportDate: Date;
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivitySummaryAssayListNavigatorLstActiveHistoResponseSchema: Schema<BioactivitySummaryAssayListNavigatorLstActiveHistoResponse> =
  s.object<BioactivitySummaryAssayListNavigatorLstActiveHistoResponse>(
    {
      cichemId: s.string(),
      dsstoxSubstanceId: s.optionalNullable(s.string()),
      assayListName: s.optionalNullable(s.string()),
      nAssayEndpointsTested: s.optionalNullable(s.int()),
      nAssayEndpointsActive: s.optionalNullable(s.int()),
      pctAssayEndpointsActive: s.optionalNullable(s.float64()),
      nAssayEndpointsTestedSc: s.optionalNullable(s.int()),
      nAssayEndpointsActiveSc: s.optionalNullable(s.int()),
      pctAssayEndpointsActiveSc: s.optionalNullable(s.float64()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
