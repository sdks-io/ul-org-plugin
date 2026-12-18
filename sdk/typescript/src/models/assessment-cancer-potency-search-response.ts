import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { assessmentCancerPotencySchema, type AssessmentCancerPotency } from "./assessment-cancer-potency.js";

/** Search response wrapper for assessment cancer potency projection */
export type AssessmentCancerPotencySearchResponse = {
  /** Combined assessment and in vivo summary records */
  data?: AssessmentCancerPotency[];
  /** Total number of records returned */
  total?: number;
  /** Suggestions for alternative queries (empty for valid results) */
  suggestions?: string[];
  /** @default "assessments-cancer-potency" */
  projection?: "assessments-cancer-potency";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const assessmentCancerPotencySearchResponseSchema: Schema<AssessmentCancerPotencySearchResponse> =
  s.object<AssessmentCancerPotencySearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => assessmentCancerPotencySchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("assessments-cancer-potency"), "assessments-cancer-potency"),
    },
    { additionalProperties: s.json() },
  );
