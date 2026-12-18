import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type CdrConsumerSummaryBatchRequest = {
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const cdrConsumerSummaryBatchRequestProperties: s.Shape<CdrConsumerSummaryBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const cdrConsumerSummaryBatchRequestInternalSchema: Schema<CdrConsumerSummaryBatchRequest> =
  s.object<CdrConsumerSummaryBatchRequest>(cdrConsumerSummaryBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const cdrConsumerSummaryBatchRequestSchema: Schema<CdrConsumerSummaryBatchRequest> = s.lazySchema(() =>
  s.object<CdrConsumerSummaryBatchRequest>(
    {
      ...cdrConsumerSummaryBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
