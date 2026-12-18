import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type CdrConsumerDataBatchRequest = {
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const cdrConsumerDataBatchRequestProperties: s.Shape<CdrConsumerDataBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const cdrConsumerDataBatchRequestInternalSchema: Schema<CdrConsumerDataBatchRequest> =
  s.object<CdrConsumerDataBatchRequest>(cdrConsumerDataBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const cdrConsumerDataBatchRequestSchema: Schema<CdrConsumerDataBatchRequest> = s.lazySchema(() =>
  s.object<CdrConsumerDataBatchRequest>(
    {
      ...cdrConsumerDataBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
