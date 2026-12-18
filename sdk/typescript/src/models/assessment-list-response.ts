import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { assessmentDetailSchema, type AssessmentDetail } from "./assessment-detail.js";

/** Keyset page of hazard assessments */
export type AssessmentListResponse = {
  data?: AssessmentDetail[];
  /** Number of records in this page */
  total?: number;
  suggestions?: string[];
  /** Effective page limit */
  limit?: number;
  /** Next cursor, or null on the last page */
  nextCursor?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const assessmentListResponseProperties: s.Shape<AssessmentListResponse> = {
  data: s.optional(s.array(s.lazy(() => assessmentDetailSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const assessmentListResponseInternalSchema: Schema<AssessmentListResponse> =
  s.object<AssessmentListResponse>(assessmentListResponseProperties, { additionalProperties: s.json() });

export const assessmentListResponseSchema: Schema<AssessmentListResponse> = s.lazySchema(() =>
  s.object<AssessmentListResponse>(
    {
      ...assessmentListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
