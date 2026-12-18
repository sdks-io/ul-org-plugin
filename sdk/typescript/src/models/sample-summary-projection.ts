import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const SampleSummaryProjection = {
  Detail: "detail",
  CipherSmplSmryPlot: "cipher-smpl-smry-plot",
} as const;
export type SampleSummaryProjection =
  | (typeof SampleSummaryProjection)[keyof typeof SampleSummaryProjection]
  | (string & {});

export const sampleSummaryProjectionSchema: EnumSchema<SampleSummaryProjection> =
  s.enumOf<SampleSummaryProjection>(SampleSummaryProjection);
