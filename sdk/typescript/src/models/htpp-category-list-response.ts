import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { htppCategoryResponseSchema, type HtppCategoryResponse } from "./htpp-category-response.js";

/** Keyset page of HTPP category records */
export type HtppCategoryListResponse = {
  data?: HtppCategoryResponse[];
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

const htppCategoryListResponseProperties: s.Shape<HtppCategoryListResponse> = {
  data: s.optional(s.array(s.lazy(() => htppCategoryResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const htppCategoryListResponseInternalSchema: Schema<HtppCategoryListResponse> =
  s.object<HtppCategoryListResponse>(htppCategoryListResponseProperties, { additionalProperties: s.json() });

export const htppCategoryListResponseSchema: Schema<HtppCategoryListResponse> = s.lazySchema(() =>
  s.object<HtppCategoryListResponse>(
    {
      ...htppCategoryListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
