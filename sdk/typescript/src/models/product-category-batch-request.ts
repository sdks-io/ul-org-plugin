import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type ProductCategoryBatchRequest = {
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const productCategoryBatchRequestProperties: s.Shape<ProductCategoryBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const productCategoryBatchRequestInternalSchema: Schema<ProductCategoryBatchRequest> =
  s.object<ProductCategoryBatchRequest>(productCategoryBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const productCategoryBatchRequestSchema: Schema<ProductCategoryBatchRequest> = s.lazySchema(() =>
  s.object<ProductCategoryBatchRequest>(
    {
      ...productCategoryBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
