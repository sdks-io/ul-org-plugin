import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  cdrIndustrialSummaryResponseSchema,
  type CdrIndustrialSummaryResponse,
} from "./cdr-industrial-summary-response.js";

/**
 * Search response wrapper for Summary of industrial processing and use categories in EPA CDR batch
 * search
 */
export type CdrIndustrialSummaryFullSearchResponse = {
  /** Summary of industrial processing and use categories in EPA CDR full records */
  data?: CdrIndustrialSummaryResponse[];
  /** Total number of matching records */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const cdrIndustrialSummaryFullSearchResponseSchema: Schema<CdrIndustrialSummaryFullSearchResponse> =
  s.object<CdrIndustrialSummaryFullSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => cdrIndustrialSummaryResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
