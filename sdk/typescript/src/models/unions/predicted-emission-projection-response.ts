import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  navigatorEmissionSummaryResponseSchema,
  type NavigatorEmissionSummaryResponse,
} from "../navigator-emission-summary-response.js";
import {
  predictedEmissionDetailResponseSchema,
  type PredictedEmissionDetailResponse,
} from "../predicted-emission-detail-response.js";

/**
 * Predicted emission row for GET search by chemical ID; the projection property selects the
 * variant.
 */
export type PredictedEmissionProjectionResponse =
  | (PredictedEmissionDetailResponse & { projection: "detail" })
  | (NavigatorEmissionSummaryResponse & { projection: "cipher-emission-summary" });

export const predictedEmissionProjectionResponseSchema: Schema<PredictedEmissionProjectionResponse> =
  s.discriminatedUnion<PredictedEmissionProjectionResponse>("projection", {
    detail: predictedEmissionDetailResponseSchema,
    "cipher-emission-summary": navigatorEmissionSummaryResponseSchema,
  });
