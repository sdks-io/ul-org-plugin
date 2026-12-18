import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for HTPP features by CiChem ID */
export type HtppFeatureBatchRequest = {
  /** List of CiChem IDs to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const htppFeatureBatchRequestProperties: s.Shape<HtppFeatureBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const htppFeatureBatchRequestInternalSchema: Schema<HtppFeatureBatchRequest> =
  s.object<HtppFeatureBatchRequest>(htppFeatureBatchRequestProperties, { additionalProperties: s.json() });

export const htppFeatureBatchRequestSchema: Schema<HtppFeatureBatchRequest> = s.lazySchema(() =>
  s.object<HtppFeatureBatchRequest>(
    {
      ...htppFeatureBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
