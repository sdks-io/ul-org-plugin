import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Representative sc sample per (aeid, substance): consensus hitcall at lowest tested conc. */
export type ScRepresentativeSampleResponse = {
  id: number;
  cichemId: string;
  dsstoxSubstanceId?: string | null;
  aeid?: number | null;
  assayComponentEndpointName?: string | null;
  conc?: number | null;
  resp?: number | null;
  bmad?: number | null;
  maxMed?: number | null;
  coff?: number | null;
  hitc?: number | null;
  spid?: string | null;
  chid?: number | null;
  s1Id?: number | null;
  s2Id?: number | null;
  exportDate: Date;
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const scRepresentativeSampleResponseSchema: Schema<ScRepresentativeSampleResponse> =
  s.object<ScRepresentativeSampleResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      dsstoxSubstanceId: s.optionalNullable(s.string()),
      aeid: s.optionalNullable(s.int()),
      assayComponentEndpointName: s.optionalNullable(s.string()),
      conc: s.optionalNullable(s.float64()),
      resp: s.optionalNullable(s.float64()),
      bmad: s.optionalNullable(s.float64()),
      maxMed: s.optionalNullable(s.float64()),
      coff: s.optionalNullable(s.float64()),
      hitc: s.optionalNullable(s.float64()),
      spid: s.optionalNullable(s.string()),
      chid: s.optionalNullable(s.int()),
      s1Id: s.optionalNullable(s.int()),
      s2Id: s.optionalNullable(s.int()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      _keysMap: {
        s1Id: "s1id",
        s2Id: "s2id",
      },
    },
    { additionalProperties: s.json() },
  );
