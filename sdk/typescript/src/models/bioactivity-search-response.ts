import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivitySummaryResponseSchema,
  type BioactivitySummaryResponse,
} from "./bioactivity-summary-response.js";

/** Search response wrapper for bioactivity */
export type BioactivitySearchResponse = {
  data?: BioactivitySummaryResponse[];
  total?: number;
  suggestions?: string[];
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivitySearchResponseSchema: Schema<BioactivitySearchResponse> =
  s.object<BioactivitySearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => bioactivitySummaryResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
