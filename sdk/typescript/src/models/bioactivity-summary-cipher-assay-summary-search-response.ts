import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivitySummaryCipherAssaySummaryResponseSchema,
  type BioactivitySummaryCipherAssaySummaryResponse,
} from "./bioactivity-summary-cipher-assay-summary-response.js";

/** Search response wrapper for the cipher-assay-summary projection */
export type BioactivitySummaryCipherAssaySummarySearchResponse = {
  data?: BioactivitySummaryCipherAssaySummaryResponse[];
  total?: number;
  suggestions?: string[];
  /** @default "cipher-assay-summary" */
  projection?: "cipher-assay-summary";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivitySummaryCipherAssaySummarySearchResponseSchema: Schema<BioactivitySummaryCipherAssaySummarySearchResponse> =
  s.object<BioactivitySummaryCipherAssaySummarySearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => bioactivitySummaryCipherAssaySummaryResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("cipher-assay-summary"), "cipher-assay-summary"),
    },
    { additionalProperties: s.json() },
  );
