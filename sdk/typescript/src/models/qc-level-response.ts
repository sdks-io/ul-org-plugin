import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** QC level metadata from CIIW Chemistry (cichem_views.mv_qc_levels) */
export type QcLevelResponse = {
  /** Data Platform surrogate key */
  id: number;
  /** Name of QC level */
  name?: string | null;
  /** Description of QC level */
  description?: string | null;
  /** Weight of QC level (higher weight = higher confidence) */
  weight?: number | null;
  /** Number of chemicals assigned to this QC level */
  chemicalCount?: number | null;
  /** Date of export */
  exportDate: string;
  /** Version of the data */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const qcLevelResponseSchema: Schema<QcLevelResponse> = s.object<QcLevelResponse>(
  {
    id: s.int(),
    name: s.optionalNullable(s.string()),
    description: s.optionalNullable(s.string()),
    weight: s.optionalNullable(s.float64()),
    chemicalCount: s.optionalNullable(s.int()),
    exportDate: s.dateOnly(),
    dataVersion: s.string(),
  },
  { additionalProperties: s.json() },
);
