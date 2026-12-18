import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for assessments by cichem_id */
export type AssessmentBatchByCichemIdRequest = {
  /** List of cichem_id values (required, non-empty) */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const assessmentBatchByCichemIdRequestProperties: s.Shape<AssessmentBatchByCichemIdRequest> = {
  cichemIds: s.array(s.string()),
};

export const assessmentBatchByCichemIdRequestInternalSchema: Schema<AssessmentBatchByCichemIdRequest> =
  s.object<AssessmentBatchByCichemIdRequest>(assessmentBatchByCichemIdRequestProperties, {
    additionalProperties: s.json(),
  });

export const assessmentBatchByCichemIdRequestSchema: Schema<AssessmentBatchByCichemIdRequest> = s.lazySchema(
  () =>
    s.object<AssessmentBatchByCichemIdRequest>(
      {
        ...assessmentBatchByCichemIdRequestProperties,
        cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
      },
      { additionalProperties: s.json() },
    ),
);
