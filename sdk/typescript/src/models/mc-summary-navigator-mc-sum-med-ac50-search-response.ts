import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  mcSummaryNavigatorMcSumMedAc50ResponseSchema,
  type McSummaryNavigatorMcSumMedAc50Response,
} from "./mc-summary-navigator-mc-sum-med-ac50-response.js";

/** Search response wrapper for the cipher-mc-sum-med-ac50 projection of mc bioactivity summary */
export type McSummaryNavigatorMcSumMedAc50SearchResponse = {
  data?: McSummaryNavigatorMcSumMedAc50Response[];
  total?: number;
  suggestions?: string[];
  /** @default "cipher-mc-sum-med-ac50" */
  projection?: "cipher-mc-sum-med-ac50";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const mcSummaryNavigatorMcSumMedAc50SearchResponseSchema: Schema<McSummaryNavigatorMcSumMedAc50SearchResponse> =
  s.object<McSummaryNavigatorMcSumMedAc50SearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => mcSummaryNavigatorMcSumMedAc50ResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("cipher-mc-sum-med-ac50"), "cipher-mc-sum-med-ac50"),
    },
    { additionalProperties: s.json() },
  );
