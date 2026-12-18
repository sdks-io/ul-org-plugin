import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  studyDetectionDetailResponseSchema,
  type StudyDetectionDetailResponse,
} from "./study-detection-detail-response.js";

/** Keyset page of study detections records */
export type StudyDetectionListResponse = {
  data?: StudyDetectionDetailResponse[];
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

const studyDetectionListResponseProperties: s.Shape<StudyDetectionListResponse> = {
  data: s.optional(s.array(s.lazy(() => studyDetectionDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const studyDetectionListResponseInternalSchema: Schema<StudyDetectionListResponse> =
  s.object<StudyDetectionListResponse>(studyDetectionListResponseProperties, {
    additionalProperties: s.json(),
  });

export const studyDetectionListResponseSchema: Schema<StudyDetectionListResponse> = s.lazySchema(() =>
  s.object<StudyDetectionListResponse>(
    {
      ...studyDetectionListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
