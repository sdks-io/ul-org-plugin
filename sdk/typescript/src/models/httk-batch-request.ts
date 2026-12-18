import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch search request for HTTK data by CiChem ID */
export type HttkBatchRequest = {
  /** List of Chemical Insights identifiers to search */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const httkBatchRequestProperties: s.Shape<HttkBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const httkBatchRequestInternalSchema: Schema<HttkBatchRequest> = s.object<HttkBatchRequest>(
  httkBatchRequestProperties,
  { additionalProperties: s.json() },
);

export const httkBatchRequestSchema: Schema<HttkBatchRequest> = s.lazySchema(() =>
  s.object<HttkBatchRequest>(
    {
      ...httkBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
