import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request by CiChem ID */
export type IntakePredictionBatchRequest = {
  /** List of CiChem IDs to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const intakePredictionBatchRequestProperties: s.Shape<IntakePredictionBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const intakePredictionBatchRequestInternalSchema: Schema<IntakePredictionBatchRequest> =
  s.object<IntakePredictionBatchRequest>(intakePredictionBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const intakePredictionBatchRequestSchema: Schema<IntakePredictionBatchRequest> = s.lazySchema(() =>
  s.object<IntakePredictionBatchRequest>(
    {
      ...intakePredictionBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
