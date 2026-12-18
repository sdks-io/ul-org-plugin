import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type ListPresenceBatchRequest = {
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const listPresenceBatchRequestProperties: s.Shape<ListPresenceBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const listPresenceBatchRequestInternalSchema: Schema<ListPresenceBatchRequest> =
  s.object<ListPresenceBatchRequest>(listPresenceBatchRequestProperties, { additionalProperties: s.json() });

export const listPresenceBatchRequestSchema: Schema<ListPresenceBatchRequest> = s.lazySchema(() =>
  s.object<ListPresenceBatchRequest>(
    {
      ...listPresenceBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
