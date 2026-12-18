import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** HTPP category aggregation response for navigator */
export type HtppCategoryNavigatorResponse = {
  /** Category name */
  catName?: string;
  /** Treatment condition */
  trtCond?: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const htppCategoryNavigatorResponseSchema: Schema<HtppCategoryNavigatorResponse> =
  s.object<HtppCategoryNavigatorResponse>(
    {
      catName: s.optional(s.string()),
      trtCond: s.optional(s.string()),
    },
    { additionalProperties: s.json() },
  );
