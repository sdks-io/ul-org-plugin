import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Per-substance sc summary: tested/active endpoint counts and % active. */
export type ScSummaryResponse = {
  id: number;
  cichemId: string;
  dsstoxSubstanceId?: string | null;
  nAssayEndpointsActiveSc?: number | null;
  nAssayEndpointsTestedSc?: number | null;
  pctAssayEndpointsActiveSc?: number | null;
  exportDate: Date;
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const scSummaryResponseSchema: Schema<ScSummaryResponse> = s.object<ScSummaryResponse>(
  {
    id: s.int(),
    cichemId: s.string(),
    dsstoxSubstanceId: s.optionalNullable(s.string()),
    nAssayEndpointsActiveSc: s.optionalNullable(s.int()),
    nAssayEndpointsTestedSc: s.optionalNullable(s.int()),
    pctAssayEndpointsActiveSc: s.optionalNullable(s.float64()),
    exportDate: s.dateTime(),
    dataVersion: s.string(),
  },
  { additionalProperties: s.json() },
);
