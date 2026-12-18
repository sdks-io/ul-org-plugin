import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type IntakePathwayBatchRequest = {
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const intakePathwayBatchRequestProperties: s.Shape<IntakePathwayBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const intakePathwayBatchRequestInternalSchema: Schema<IntakePathwayBatchRequest> =
  s.object<IntakePathwayBatchRequest>(intakePathwayBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const intakePathwayBatchRequestSchema: Schema<IntakePathwayBatchRequest> = s.lazySchema(() =>
  s.object<IntakePathwayBatchRequest>(
    {
      ...intakePathwayBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
