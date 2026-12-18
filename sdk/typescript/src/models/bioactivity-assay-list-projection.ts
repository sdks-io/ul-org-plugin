import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const BioactivityAssayListProjection = {
  Detail: "detail",
  CipherPotencyAssayList: "cipher-potency-assay-list",
  CipherPotencyTissue: "cipher-potency-tissue",
} as const;
export type BioactivityAssayListProjection =
  | (typeof BioactivityAssayListProjection)[keyof typeof BioactivityAssayListProjection]
  | (string & {});

export const bioactivityAssayListProjectionSchema: EnumSchema<BioactivityAssayListProjection> =
  s.enumOf<BioactivityAssayListProjection>(BioactivityAssayListProjection);
