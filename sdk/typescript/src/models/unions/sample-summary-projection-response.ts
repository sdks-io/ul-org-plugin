import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  sampleSummaryDetailResponseSchema,
  type SampleSummaryDetailResponse,
} from "../sample-summary-detail-response.js";
import {
  sampleSummaryNavigatorPlotResponseSchema,
  type SampleSummaryNavigatorPlotResponse,
} from "../sample-summary-navigator-plot-response.js";

/** Sample summary row search by CiChem ID; the projection property selects the variant. */
export type SampleSummaryProjectionResponse =
  | (SampleSummaryDetailResponse & { projection: "detail" })
  | (SampleSummaryNavigatorPlotResponse & { projection: "cipher-smpl-smry-plot" });

export const sampleSummaryProjectionResponseSchema: Schema<SampleSummaryProjectionResponse> =
  s.discriminatedUnion<SampleSummaryProjectionResponse>("projection", {
    detail: sampleSummaryDetailResponseSchema,
    "cipher-smpl-smry-plot": sampleSummaryNavigatorPlotResponseSchema,
  });
