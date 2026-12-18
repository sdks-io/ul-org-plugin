import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for sample summaries by cichem_id list */
export type SampleSummaryBatchRequest = {
  /** List of cichem_id values to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const sampleSummaryBatchRequestProperties: s.Shape<SampleSummaryBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const sampleSummaryBatchRequestInternalSchema: Schema<SampleSummaryBatchRequest> =
  s.object<SampleSummaryBatchRequest>(sampleSummaryBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const sampleSummaryBatchRequestSchema: Schema<SampleSummaryBatchRequest> = s.lazySchema(() =>
  s.object<SampleSummaryBatchRequest>(
    {
      ...sampleSummaryBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
