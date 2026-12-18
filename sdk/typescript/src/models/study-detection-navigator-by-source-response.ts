import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Study detections aggregated by source and medium for Navigator group population analysis */
export type StudyDetectionNavigatorBySourceResponse = {
  /** Chemical identifier */
  cichemId: string;
  /** Harmonized medium classification */
  harmonizedMedium?: string | null;
  /** Short source name for grouping */
  shortSourceName?: string | null;
  /** Count of distinct studies */
  nStudies?: number | null;
  /** @default "cipher-grp-pop-by-source" */
  projection?: "cipher-grp-pop-by-source";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const studyDetectionNavigatorBySourceResponseSchema: Schema<StudyDetectionNavigatorBySourceResponse> =
  s.object<StudyDetectionNavigatorBySourceResponse>(
    {
      cichemId: s.string(),
      harmonizedMedium: s.optionalNullable(s.string()),
      shortSourceName: s.optionalNullable(s.string()),
      nStudies: s.optionalNullable(s.int()),
      projection: s.defaulted(s.literal("cipher-grp-pop-by-source"), "cipher-grp-pop-by-source"),
    },
    { additionalProperties: s.json() },
  );
