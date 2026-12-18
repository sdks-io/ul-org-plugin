import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const BioactivitySummaryAssayListProjection = {
  Detail: "detail",
  CipherLstCovHisto: "cipher-lst-cov-histo",
  CipherLstActiveHisto: "cipher-lst-active-histo",
} as const;
export type BioactivitySummaryAssayListProjection =
  | (typeof BioactivitySummaryAssayListProjection)[keyof typeof BioactivitySummaryAssayListProjection]
  | (string & {});

export const bioactivitySummaryAssayListProjectionSchema: EnumSchema<BioactivitySummaryAssayListProjection> =
  s.enumOf<BioactivitySummaryAssayListProjection>(BioactivitySummaryAssayListProjection);
