import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  assessmentCancerPotencySearchResponseSchema,
  type AssessmentCancerPotencySearchResponse,
} from "../assessment-cancer-potency-search-response.js";
import {
  assessmentDetailSearchResponseSchema,
  type AssessmentDetailSearchResponse,
} from "../assessment-detail-search-response.js";
import {
  assessmentNavigatorSearchResponseSchema,
  type AssessmentNavigatorSearchResponse,
} from "../assessment-navigator-search-response.js";
import {
  assessmentNoncancerSearchResponseSchema,
  type AssessmentNoncancerSearchResponse,
} from "../assessment-noncancer-search-response.js";

/**
 * Assessment search wrapper for GET and POST by CiChem ID; the projection property selects the
 * variant.
 */
export type AssessmentProjectionResponse =
  | (AssessmentDetailSearchResponse & { projection: "detail" })
  | (AssessmentNavigatorSearchResponse & { projection: "cipher-exec-summary" })
  | (AssessmentNoncancerSearchResponse & { projection: "noncancer-assessments" })
  | (AssessmentCancerPotencySearchResponse & { projection: "assessments-cancer-potency" });

export const assessmentProjectionResponseSchema: Schema<AssessmentProjectionResponse> =
  s.discriminatedUnion<AssessmentProjectionResponse>("projection", {
    detail: assessmentDetailSearchResponseSchema,
    "cipher-exec-summary": assessmentNavigatorSearchResponseSchema,
    "noncancer-assessments": assessmentNoncancerSearchResponseSchema,
    "assessments-cancer-potency": assessmentCancerPotencySearchResponseSchema,
  });
