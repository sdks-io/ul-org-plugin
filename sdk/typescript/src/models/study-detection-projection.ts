import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const StudyDetectionProjection = {
  Detail: "detail",
  CipherGrpPopBySource: "cipher-grp-pop-by-source",
  CipherGrpPopByCountry: "cipher-grp-pop-by-country",
} as const;
export type StudyDetectionProjection =
  | (typeof StudyDetectionProjection)[keyof typeof StudyDetectionProjection]
  | (string & {});

export const studyDetectionProjectionSchema: EnumSchema<StudyDetectionProjection> =
  s.enumOf<StudyDetectionProjection>(StudyDetectionProjection);
