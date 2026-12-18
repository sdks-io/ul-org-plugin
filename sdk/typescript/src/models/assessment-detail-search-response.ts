import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { assessmentDetailSchema, type AssessmentDetail } from "./assessment-detail.js";

/** Search response wrapper for assessment detail projection */
export type AssessmentDetailSearchResponse = {
  /** Assessment search results */
  data?: AssessmentDetail[];
  /** Total number of results */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const assessmentDetailSearchResponseSchema: Schema<AssessmentDetailSearchResponse> =
  s.object<AssessmentDetailSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => assessmentDetailSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
