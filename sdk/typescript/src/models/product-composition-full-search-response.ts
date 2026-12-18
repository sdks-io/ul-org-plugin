import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  productCompositionResponseSchema,
  type ProductCompositionResponse,
} from "./product-composition-response.js";

/** Search response wrapper for product compositions */
export type ProductCompositionFullSearchResponse = {
  /** Product composition records */
  data?: ProductCompositionResponse[];
  /** Total number of matching records */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const productCompositionFullSearchResponseSchema: Schema<ProductCompositionFullSearchResponse> =
  s.object<ProductCompositionFullSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => productCompositionResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
