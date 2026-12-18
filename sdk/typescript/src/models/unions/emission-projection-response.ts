import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import { emissionDetailResponseSchema, type EmissionDetailResponse } from "../emission-detail-response.js";
import {
  navigatorEmissionSummaryResponseSchema,
  type NavigatorEmissionSummaryResponse,
} from "../navigator-emission-summary-response.js";

/**
 * Emission row for search by chemical ID (GET and batch POST); the projection property selects the
 * variant.
 */
export type EmissionProjectionResponse =
  | (EmissionDetailResponse & { projection: "detail" })
  | (NavigatorEmissionSummaryResponse & { projection: "cipher-emission-summary" });

export const emissionProjectionResponseSchema: Schema<EmissionProjectionResponse> =
  s.discriminatedUnion<EmissionProjectionResponse>("projection", {
    detail: emissionDetailResponseSchema,
    "cipher-emission-summary": navigatorEmissionSummaryResponseSchema,
  });
