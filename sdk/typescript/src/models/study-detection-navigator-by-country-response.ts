import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Study detections aggregated by country and medium for Navigator group population analysis */
export type StudyDetectionNavigatorByCountryResponse = {
  /** Chemical identifier */
  cichemId: string;
  /** Harmonized medium classification */
  harmonizedMedium?: string | null;
  /** Country name for grouping */
  country?: string | null;
  /** Count of distinct studies */
  nStudies?: number | null;
  /** @default "cipher-grp-pop-by-country" */
  projection?: "cipher-grp-pop-by-country";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const studyDetectionNavigatorByCountryResponseSchema: Schema<StudyDetectionNavigatorByCountryResponse> =
  s.object<StudyDetectionNavigatorByCountryResponse>(
    {
      cichemId: s.string(),
      harmonizedMedium: s.optionalNullable(s.string()),
      country: s.optionalNullable(s.string()),
      nStudies: s.optionalNullable(s.int()),
      projection: s.defaulted(s.literal("cipher-grp-pop-by-country"), "cipher-grp-pop-by-country"),
    },
    { additionalProperties: s.json() },
  );
