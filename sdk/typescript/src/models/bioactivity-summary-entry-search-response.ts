import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivitySummaryEntryResponseSchema,
  type BioactivitySummaryEntryResponse,
} from "./bioactivity-summary-entry-response.js";

/** Search response wrapper for bioactivity-summary */
export type BioactivitySummaryEntrySearchResponse = {
  data?: BioactivitySummaryEntryResponse[];
  total?: number;
  suggestions?: string[];
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivitySummaryEntrySearchResponseSchema: Schema<BioactivitySummaryEntrySearchResponse> =
  s.object<BioactivitySummaryEntrySearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => bioactivitySummaryEntryResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
