import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  cdrConsumerSummaryResponseSchema,
  type CdrConsumerSummaryResponse,
} from "./cdr-consumer-summary-response.js";

/** Search response wrapper for CDR consumer summary batch search */
export type CdrConsumerSummaryFullSearchResponse = {
  /** CDR consumer summary full records */
  data?: CdrConsumerSummaryResponse[];
  /** Total number of matching records */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const cdrConsumerSummaryFullSearchResponseSchema: Schema<CdrConsumerSummaryFullSearchResponse> =
  s.object<CdrConsumerSummaryFullSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => cdrConsumerSummaryResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
