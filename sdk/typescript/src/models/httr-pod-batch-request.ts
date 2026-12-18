import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for HTTR PODs by CiChem ID */
export type HttrPodBatchRequest = {
  /** List of CiChem IDs to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const httrPodBatchRequestProperties: s.Shape<HttrPodBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const httrPodBatchRequestInternalSchema: Schema<HttrPodBatchRequest> = s.object<HttrPodBatchRequest>(
  httrPodBatchRequestProperties,
  { additionalProperties: s.json() },
);

export const httrPodBatchRequestSchema: Schema<HttrPodBatchRequest> = s.lazySchema(() =>
  s.object<HttrPodBatchRequest>(
    {
      ...httrPodBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
