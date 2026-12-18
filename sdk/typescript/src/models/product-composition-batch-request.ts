import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type ProductCompositionBatchRequest = {
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const productCompositionBatchRequestProperties: s.Shape<ProductCompositionBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const productCompositionBatchRequestInternalSchema: Schema<ProductCompositionBatchRequest> =
  s.object<ProductCompositionBatchRequest>(productCompositionBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const productCompositionBatchRequestSchema: Schema<ProductCompositionBatchRequest> = s.lazySchema(() =>
  s.object<ProductCompositionBatchRequest>(
    {
      ...productCompositionBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
