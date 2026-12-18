import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import { htppPodDetailResponseSchema, type HtppPodDetailResponse } from "../htpp-pod-detail-response.js";
import {
  profilingPodNavigatorWrapperResponseSchema,
  type ProfilingPodNavigatorWrapperResponse,
} from "../profiling-pod-navigator-wrapper-response.js";

/**
 * HtppPod item returned by the by-cichem-id endpoints; the projection property selects the variant.
 */
export type HtppPodProjectionResponse =
  | (HtppPodDetailResponse & { projection: "detail" })
  | (ProfilingPodNavigatorWrapperResponse & { projection: "cipher-pod" });

export const htppPodProjectionResponseSchema: Schema<HtppPodProjectionResponse> =
  s.discriminatedUnion<HtppPodProjectionResponse>("projection", {
    detail: htppPodDetailResponseSchema,
    "cipher-pod": profilingPodNavigatorWrapperResponseSchema,
  });
