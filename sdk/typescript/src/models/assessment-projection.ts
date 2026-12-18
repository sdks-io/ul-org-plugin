import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const AssessmentProjection = {
  Detail: "detail",
  CipherExecSummary: "cipher-exec-summary",
  NoncancerAssessments: "noncancer-assessments",
  AssessmentsCancerPotency: "assessments-cancer-potency",
} as const;
export type AssessmentProjection =
  | (typeof AssessmentProjection)[keyof typeof AssessmentProjection]
  | (string & {});

export const assessmentProjectionSchema: EnumSchema<AssessmentProjection> =
  s.enumOf<AssessmentProjection>(AssessmentProjection);
