import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const ToxcastErPathwayModelProjection = {
  Detail: "detail",
  CipherToxcastEr: "cipher-toxcast-er",
} as const;
export type ToxcastErPathwayModelProjection =
  | (typeof ToxcastErPathwayModelProjection)[keyof typeof ToxcastErPathwayModelProjection]
  | (string & {});

export const toxcastErPathwayModelProjectionSchema: EnumSchema<ToxcastErPathwayModelProjection> =
  s.enumOf<ToxcastErPathwayModelProjection>(ToxcastErPathwayModelProjection);
