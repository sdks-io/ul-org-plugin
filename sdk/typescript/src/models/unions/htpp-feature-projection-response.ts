import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  htppFeatureDetailResponseSchema,
  type HtppFeatureDetailResponse,
} from "../htpp-feature-detail-response.js";
import {
  htppFeatureNavigatorWrapperResponseSchema,
  type HtppFeatureNavigatorWrapperResponse,
} from "../htpp-feature-navigator-wrapper-response.js";

/**
 * HtppFeature item returned by the by-cichem-id endpoints; the projection property selects the
 * variant.
 */
export type HtppFeatureProjectionResponse =
  | (HtppFeatureDetailResponse & { projection: "detail" })
  | (HtppFeatureNavigatorWrapperResponse & { projection: "cipher-htpp-feature" });

export const htppFeatureProjectionResponseSchema: Schema<HtppFeatureProjectionResponse> =
  s.discriminatedUnion<HtppFeatureProjectionResponse>("projection", {
    detail: htppFeatureDetailResponseSchema,
    "cipher-htpp-feature": htppFeatureNavigatorWrapperResponseSchema,
  });
