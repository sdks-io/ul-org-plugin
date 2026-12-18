import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const HtppFeatureProjection = {
  Detail: "detail",
  CipherHtppFeature: "cipher-htpp-feature",
} as const;
export type HtppFeatureProjection =
  | (typeof HtppFeatureProjection)[keyof typeof HtppFeatureProjection]
  | (string & {});

export const htppFeatureProjectionSchema: EnumSchema<HtppFeatureProjection> =
  s.enumOf<HtppFeatureProjection>(HtppFeatureProjection);
