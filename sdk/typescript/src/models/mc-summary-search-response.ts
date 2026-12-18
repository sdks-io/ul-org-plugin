import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { mcSummaryResponseSchema, type McSummaryResponse } from "./mc-summary-response.js";

/** Search response wrapper for mc bioactivity summary */
export type McSummarySearchResponse = {
  data?: McSummaryResponse[];
  total?: number;
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const mcSummarySearchResponseSchema: Schema<McSummarySearchResponse> =
  s.object<McSummarySearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => mcSummaryResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
