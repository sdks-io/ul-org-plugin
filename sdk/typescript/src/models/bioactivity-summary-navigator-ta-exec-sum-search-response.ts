import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivitySummaryNavigatorTaExecSumResponseSchema,
  type BioactivitySummaryNavigatorTaExecSumResponse,
} from "./bioactivity-summary-navigator-ta-exec-sum-response.js";

/** Search response wrapper for bioactivity-summary cipher-ta-exec-sum projection */
export type BioactivitySummaryNavigatorTaExecSumSearchResponse = {
  data?: BioactivitySummaryNavigatorTaExecSumResponse[];
  total?: number;
  suggestions?: string[];
  /** @default "cipher-ta-exec-sum" */
  projection?: "cipher-ta-exec-sum";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivitySummaryNavigatorTaExecSumSearchResponseSchema: Schema<BioactivitySummaryNavigatorTaExecSumSearchResponse> =
  s.object<BioactivitySummaryNavigatorTaExecSumSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => bioactivitySummaryNavigatorTaExecSumResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("cipher-ta-exec-sum"), "cipher-ta-exec-sum"),
    },
    { additionalProperties: s.json() },
  );
