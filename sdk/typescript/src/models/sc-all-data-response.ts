import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Single-concentration (sc) points joined to chemical/sample and endpoint; one row per sc1 point.
 */
export type ScAllDataResponse = {
  id: number;
  cichemId: string;
  dsstoxSubstanceId?: string | null;
  aeid?: number | null;
  assayComponentEndpointName?: string | null;
  acid?: number | null;
  conc?: number | null;
  bval?: number | null;
  pval?: number | null;
  resp?: number | null;
  bmad?: number | null;
  maxMed?: number | null;
  coff?: number | null;
  hitc?: number | null;
  tmpi?: number | null;
  chid?: number | null;
  spid?: string | null;
  s0Id?: number | null;
  s1Id?: number | null;
  s2Id?: number | null;
  exportDate: Date;
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const scAllDataResponseSchema: Schema<ScAllDataResponse> = s.object<ScAllDataResponse>(
  {
    id: s.int(),
    cichemId: s.string(),
    dsstoxSubstanceId: s.optionalNullable(s.string()),
    aeid: s.optionalNullable(s.int()),
    assayComponentEndpointName: s.optionalNullable(s.string()),
    acid: s.optionalNullable(s.int()),
    conc: s.optionalNullable(s.float64()),
    bval: s.optionalNullable(s.float64()),
    pval: s.optionalNullable(s.float64()),
    resp: s.optionalNullable(s.float64()),
    bmad: s.optionalNullable(s.float64()),
    maxMed: s.optionalNullable(s.float64()),
    coff: s.optionalNullable(s.float64()),
    hitc: s.optionalNullable(s.float64()),
    tmpi: s.optionalNullable(s.int()),
    chid: s.optionalNullable(s.int()),
    spid: s.optionalNullable(s.string()),
    s0Id: s.optionalNullable(s.int()),
    s1Id: s.optionalNullable(s.int()),
    s2Id: s.optionalNullable(s.int()),
    exportDate: s.dateTime(),
    dataVersion: s.string(),
    _keysMap: {
      s0Id: "s0id",
      s1Id: "s1id",
      s2Id: "s2id",
    },
  },
  { additionalProperties: s.json() },
);
