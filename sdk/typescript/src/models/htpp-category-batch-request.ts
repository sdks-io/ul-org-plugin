import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for HTPP categories by CiChem ID */
export type HtppCategoryBatchRequest = {
  /** List of CiChem IDs to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const htppCategoryBatchRequestProperties: s.Shape<HtppCategoryBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const htppCategoryBatchRequestInternalSchema: Schema<HtppCategoryBatchRequest> =
  s.object<HtppCategoryBatchRequest>(htppCategoryBatchRequestProperties, { additionalProperties: s.json() });

export const htppCategoryBatchRequestSchema: Schema<HtppCategoryBatchRequest> = s.lazySchema(() =>
  s.object<HtppCategoryBatchRequest>(
    {
      ...htppCategoryBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
