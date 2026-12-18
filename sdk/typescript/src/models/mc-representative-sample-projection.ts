import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const McRepresentativeSampleProjection = {
  Detail: "detail",
  CipherMbcDistHisto: "cipher-mbc-dist-histo",
} as const;
export type McRepresentativeSampleProjection =
  | (typeof McRepresentativeSampleProjection)[keyof typeof McRepresentativeSampleProjection]
  | (string & {});

export const mcRepresentativeSampleProjectionSchema: EnumSchema<McRepresentativeSampleProjection> =
  s.enumOf<McRepresentativeSampleProjection>(McRepresentativeSampleProjection);
