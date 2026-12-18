import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type FunctionalUseBatchRequest = {
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const functionalUseBatchRequestProperties: s.Shape<FunctionalUseBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const functionalUseBatchRequestInternalSchema: Schema<FunctionalUseBatchRequest> =
  s.object<FunctionalUseBatchRequest>(functionalUseBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const functionalUseBatchRequestSchema: Schema<FunctionalUseBatchRequest> = s.lazySchema(() =>
  s.object<FunctionalUseBatchRequest>(
    {
      ...functionalUseBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
