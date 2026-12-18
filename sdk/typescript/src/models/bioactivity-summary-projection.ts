import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const BioactivitySummaryProjection = {
  Detail: "detail",
  CipherTaExecSum: "cipher-ta-exec-sum",
  CipherAssaySummary: "cipher-assay-summary",
} as const;
export type BioactivitySummaryProjection =
  | (typeof BioactivitySummaryProjection)[keyof typeof BioactivitySummaryProjection]
  | (string & {});

export const bioactivitySummaryProjectionSchema: EnumSchema<BioactivitySummaryProjection> =
  s.enumOf<BioactivitySummaryProjection>(BioactivitySummaryProjection);
