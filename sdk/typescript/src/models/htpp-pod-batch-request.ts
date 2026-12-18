import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for HTPP PODs by CiChem ID */
export type HtppPodBatchRequest = {
  /** List of CiChem IDs to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const htppPodBatchRequestProperties: s.Shape<HtppPodBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const htppPodBatchRequestInternalSchema: Schema<HtppPodBatchRequest> = s.object<HtppPodBatchRequest>(
  htppPodBatchRequestProperties,
  { additionalProperties: s.json() },
);

export const htppPodBatchRequestSchema: Schema<HtppPodBatchRequest> = s.lazySchema(() =>
  s.object<HtppPodBatchRequest>(
    {
      ...htppPodBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
