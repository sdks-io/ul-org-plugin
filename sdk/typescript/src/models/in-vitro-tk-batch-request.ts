import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch search request for in vitro TK data by CiChem ID */
export type InVitroTkBatchRequest = {
  /** List of Chemical Insights identifiers to search */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const inVitroTkBatchRequestProperties: s.Shape<InVitroTkBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const inVitroTkBatchRequestInternalSchema: Schema<InVitroTkBatchRequest> =
  s.object<InVitroTkBatchRequest>(inVitroTkBatchRequestProperties, { additionalProperties: s.json() });

export const inVitroTkBatchRequestSchema: Schema<InVitroTkBatchRequest> = s.lazySchema(() =>
  s.object<InVitroTkBatchRequest>(
    {
      ...inVitroTkBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
