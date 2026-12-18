import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { productCategoryResponseSchema, type ProductCategoryResponse } from "./product-category-response.js";

/** Search response wrapper for product categories */
export type ProductCategoryFullSearchResponse = {
  /** Product category records */
  data?: ProductCategoryResponse[];
  /** Total number of matching records */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const productCategoryFullSearchResponseSchema: Schema<ProductCategoryFullSearchResponse> =
  s.object<ProductCategoryFullSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => productCategoryResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
