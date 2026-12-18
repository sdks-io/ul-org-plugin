import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Per-substance x assay-list sc summary: tested/active counts, % active, % screened. */
export type ScSummaryAssayListResponse = {
  id: number;
  cichemId: string;
  dsstoxSubstanceId?: string | null;
  assayListId?: number | null;
  assayListName?: string | null;
  nAssayEndpointsInList?: number | null;
  nAssayEndpointsActiveSc?: number | null;
  nAssayEndpointsTestedSc?: number | null;
  pctAssayEndpointsActiveSc?: number | null;
  pctScreenedSc?: number | null;
  exportDate: Date;
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const scSummaryAssayListResponseSchema: Schema<ScSummaryAssayListResponse> =
  s.object<ScSummaryAssayListResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      dsstoxSubstanceId: s.optionalNullable(s.string()),
      assayListId: s.optionalNullable(s.int()),
      assayListName: s.optionalNullable(s.string()),
      nAssayEndpointsInList: s.optionalNullable(s.int()),
      nAssayEndpointsActiveSc: s.optionalNullable(s.int()),
      nAssayEndpointsTestedSc: s.optionalNullable(s.int()),
      pctAssayEndpointsActiveSc: s.optionalNullable(s.float64()),
      pctScreenedSc: s.optionalNullable(s.float64()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
