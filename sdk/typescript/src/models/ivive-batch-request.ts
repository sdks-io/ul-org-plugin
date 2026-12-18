import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch search request for IVIVE data by CiChem ID */
export type IviveBatchRequest = {
  /** List of Chemical Insights identifiers to search */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const iviveBatchRequestProperties: s.Shape<IviveBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const iviveBatchRequestInternalSchema: Schema<IviveBatchRequest> = s.object<IviveBatchRequest>(
  iviveBatchRequestProperties,
  { additionalProperties: s.json() },
);

export const iviveBatchRequestSchema: Schema<IviveBatchRequest> = s.lazySchema(() =>
  s.object<IviveBatchRequest>(
    {
      ...iviveBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
