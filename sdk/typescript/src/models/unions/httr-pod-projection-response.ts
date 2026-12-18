import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import { httrPodDetailResponseSchema, type HttrPodDetailResponse } from "../httr-pod-detail-response.js";
import {
  httrPodNavigatorResponseSchema,
  type HttrPodNavigatorResponse,
} from "../httr-pod-navigator-response.js";

/**
 * HttrPod item returned by the by-cichem-id endpoints; the projection property selects the variant.
 */
export type HttrPodProjectionResponse =
  | (HttrPodDetailResponse & { projection: "detail" })
  | (HttrPodNavigatorResponse & { projection: "cipher-httr-pod" });

export const httrPodProjectionResponseSchema: Schema<HttrPodProjectionResponse> =
  s.discriminatedUnion<HttrPodProjectionResponse>("projection", {
    detail: httrPodDetailResponseSchema,
    "cipher-httr-pod": httrPodNavigatorResponseSchema,
  });
