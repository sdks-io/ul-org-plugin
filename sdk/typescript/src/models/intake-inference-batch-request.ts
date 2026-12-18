import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for exposure inferences by CiChem ID */
export type IntakeInferenceBatchRequest = {
  /** List of CiChem IDs to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const intakeInferenceBatchRequestProperties: s.Shape<IntakeInferenceBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const intakeInferenceBatchRequestInternalSchema: Schema<IntakeInferenceBatchRequest> =
  s.object<IntakeInferenceBatchRequest>(intakeInferenceBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const intakeInferenceBatchRequestSchema: Schema<IntakeInferenceBatchRequest> = s.lazySchema(() =>
  s.object<IntakeInferenceBatchRequest>(
    {
      ...intakeInferenceBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
