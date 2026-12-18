import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const McSummaryProjection = {
  CipherMcSumMedAc50: "cipher-mc-sum-med-ac50",
} as const;
export type McSummaryProjection =
  | (typeof McSummaryProjection)[keyof typeof McSummaryProjection]
  | (string & {});

export const mcSummaryProjectionSchema: EnumSchema<McSummaryProjection> =
  s.enumOf<McSummaryProjection>(McSummaryProjection);
