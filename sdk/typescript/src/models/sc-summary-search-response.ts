import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { scSummaryResponseSchema, type ScSummaryResponse } from "./sc-summary-response.js";

/** Search response wrapper for sc bioactivity summary */
export type ScSummarySearchResponse = {
  data?: ScSummaryResponse[];
  total?: number;
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const scSummarySearchResponseSchema: Schema<ScSummarySearchResponse> =
  s.object<ScSummarySearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => scSummaryResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
