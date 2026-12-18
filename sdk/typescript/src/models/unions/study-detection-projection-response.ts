import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  studyDetectionDetailResponseSchema,
  type StudyDetectionDetailResponse,
} from "../study-detection-detail-response.js";
import {
  studyDetectionNavigatorByCountryResponseSchema,
  type StudyDetectionNavigatorByCountryResponse,
} from "../study-detection-navigator-by-country-response.js";
import {
  studyDetectionNavigatorBySourceResponseSchema,
  type StudyDetectionNavigatorBySourceResponse,
} from "../study-detection-navigator-by-source-response.js";

/** Study detections row search by CiChem ID; the projection property selects the variant. */
export type StudyDetectionProjectionResponse =
  | (StudyDetectionDetailResponse & { projection: "detail" })
  | (StudyDetectionNavigatorBySourceResponse & { projection: "cipher-grp-pop-by-source" })
  | (StudyDetectionNavigatorByCountryResponse & { projection: "cipher-grp-pop-by-country" });

export const studyDetectionProjectionResponseSchema: Schema<StudyDetectionProjectionResponse> =
  s.discriminatedUnion<StudyDetectionProjectionResponse>("projection", {
    detail: studyDetectionDetailResponseSchema,
    "cipher-grp-pop-by-source": studyDetectionNavigatorBySourceResponseSchema,
    "cipher-grp-pop-by-country": studyDetectionNavigatorByCountryResponseSchema,
  });
