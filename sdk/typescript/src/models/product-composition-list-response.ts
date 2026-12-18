import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  productCompositionResponseSchema,
  type ProductCompositionResponse,
} from "./product-composition-response.js";

/** Keyset page of product composition records */
export type ProductCompositionListResponse = {
  data?: ProductCompositionResponse[];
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

const productCompositionListResponseProperties: s.Shape<ProductCompositionListResponse> = {
  data: s.optional(s.array(s.lazy(() => productCompositionResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const productCompositionListResponseInternalSchema: Schema<ProductCompositionListResponse> =
  s.object<ProductCompositionListResponse>(productCompositionListResponseProperties, {
    additionalProperties: s.json(),
  });

export const productCompositionListResponseSchema: Schema<ProductCompositionListResponse> = s.lazySchema(() =>
  s.object<ProductCompositionListResponse>(
    {
      ...productCompositionListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
