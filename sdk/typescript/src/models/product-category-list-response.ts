import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { productCategoryResponseSchema, type ProductCategoryResponse } from "./product-category-response.js";

/** Keyset page of product category records */
export type ProductCategoryListResponse = {
  data?: ProductCategoryResponse[];
  /** Number of records in this page */
  total?: number;
  suggestions?: string[];
  /** Effective page limit */
  limit?: number;
  /** Next cursor, or null on the last page */
  nextCursor?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const productCategoryListResponseProperties: s.Shape<ProductCategoryListResponse> = {
  data: s.optional(s.array(s.lazy(() => productCategoryResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const productCategoryListResponseInternalSchema: Schema<ProductCategoryListResponse> =
  s.object<ProductCategoryListResponse>(productCategoryListResponseProperties, {
    additionalProperties: s.json(),
  });

export const productCategoryListResponseSchema: Schema<ProductCategoryListResponse> = s.lazySchema(() =>
  s.object<ProductCategoryListResponse>(
    {
      ...productCategoryListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
