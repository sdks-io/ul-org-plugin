import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const ToxcastArPathwayModelProjection = {
  Detail: "detail",
  CipherToxcastAr: "cipher-toxcast-ar",
} as const;
export type ToxcastArPathwayModelProjection =
  | (typeof ToxcastArPathwayModelProjection)[keyof typeof ToxcastArPathwayModelProjection]
  | (string & {});

export const toxcastArPathwayModelProjectionSchema: EnumSchema<ToxcastArPathwayModelProjection> =
  s.enumOf<ToxcastArPathwayModelProjection>(ToxcastArPathwayModelProjection);
