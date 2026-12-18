import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for study detections by cichem_id list */
export type StudyDetectionBatchRequest = {
  /** List of cichem_id values to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const studyDetectionBatchRequestProperties: s.Shape<StudyDetectionBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const studyDetectionBatchRequestInternalSchema: Schema<StudyDetectionBatchRequest> =
  s.object<StudyDetectionBatchRequest>(studyDetectionBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const studyDetectionBatchRequestSchema: Schema<StudyDetectionBatchRequest> = s.lazySchema(() =>
  s.object<StudyDetectionBatchRequest>(
    {
      ...studyDetectionBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
