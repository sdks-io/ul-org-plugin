import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const BioactivityProjection = {
  Detail: "detail",
  CipherPotencyDetails: "cipher-potency-details",
} as const;
export type BioactivityProjection =
  | (typeof BioactivityProjection)[keyof typeof BioactivityProjection]
  | (string & {});

export const bioactivityProjectionSchema: EnumSchema<BioactivityProjection> =
  s.enumOf<BioactivityProjection>(BioactivityProjection);
