import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Cipher assay-list coverage histogram projection: per-substance x assay-list screening coverage.
 */
export type BioactivitySummaryAssayListNavigatorLstCovHistoResponse = {
  cichemId: string;
  dsstoxSubstanceId?: string | null;
  assayListName?: string | null;
  nAssayEndpointsInList?: number | null;
  nAssayEndpointsTested?: number | null;
  pctScreened?: number | null;
  nAssayEndpointsTestedSc?: number | null;
  pctScreenedSc?: number | null;
  exportDate: Date;
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivitySummaryAssayListNavigatorLstCovHistoResponseSchema: Schema<BioactivitySummaryAssayListNavigatorLstCovHistoResponse> =
  s.object<BioactivitySummaryAssayListNavigatorLstCovHistoResponse>(
    {
      cichemId: s.string(),
      dsstoxSubstanceId: s.optionalNullable(s.string()),
      assayListName: s.optionalNullable(s.string()),
      nAssayEndpointsInList: s.optionalNullable(s.int()),
      nAssayEndpointsTested: s.optionalNullable(s.int()),
      pctScreened: s.optionalNullable(s.float64()),
      nAssayEndpointsTestedSc: s.optionalNullable(s.int()),
      pctScreenedSc: s.optionalNullable(s.float64()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
