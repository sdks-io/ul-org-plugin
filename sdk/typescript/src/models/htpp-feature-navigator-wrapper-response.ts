import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  htppCategoryNavigatorResponseSchema,
  type HtppCategoryNavigatorResponse,
} from "./htpp-category-navigator-response.js";
import {
  htppFeatureNavigatorResponseSchema,
  type HtppFeatureNavigatorResponse,
} from "./htpp-feature-navigator-response.js";

/** HTPP feature navigator wrapper response with features and category data */
export type HtppFeatureNavigatorWrapperResponse = {
  /** List of HTPP feature records */
  features?: HtppFeatureNavigatorResponse[];
  /** List of category and treatment condition combinations */
  categories?: HtppCategoryNavigatorResponse[];
  /** @default "cipher-htpp-feature" */
  projection?: "cipher-htpp-feature";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const htppFeatureNavigatorWrapperResponseSchema: Schema<HtppFeatureNavigatorWrapperResponse> =
  s.object<HtppFeatureNavigatorWrapperResponse>(
    {
      features: s.optional(s.array(s.lazy(() => htppFeatureNavigatorResponseSchema))),
      categories: s.optional(s.array(s.lazy(() => htppCategoryNavigatorResponseSchema))),
      projection: s.defaulted(s.literal("cipher-htpp-feature"), "cipher-htpp-feature"),
    },
    { additionalProperties: s.json() },
  );
