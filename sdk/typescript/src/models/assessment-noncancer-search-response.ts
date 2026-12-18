import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { assessmentNoncancerSchema, type AssessmentNoncancer } from "./assessment-noncancer.js";

/** Search response wrapper for assessment noncancer executive summary projection */
export type AssessmentNoncancerSearchResponse = {
  /** Combined assessment and in vivo summary records */
  data?: AssessmentNoncancer[];
  /** Total number of records returned */
  total?: number;
  /** Suggestions for alternative queries (empty for valid results) */
  suggestions?: string[];
  /** @default "noncancer-assessments" */
  projection?: "noncancer-assessments";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const assessmentNoncancerSearchResponseSchema: Schema<AssessmentNoncancerSearchResponse> =
  s.object<AssessmentNoncancerSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => assessmentNoncancerSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("noncancer-assessments"), "noncancer-assessments"),
    },
    { additionalProperties: s.json() },
  );
