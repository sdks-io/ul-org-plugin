import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type PredictedFunctionalUseBatchRequest = {
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const predictedFunctionalUseBatchRequestProperties: s.Shape<PredictedFunctionalUseBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const predictedFunctionalUseBatchRequestInternalSchema: Schema<PredictedFunctionalUseBatchRequest> =
  s.object<PredictedFunctionalUseBatchRequest>(predictedFunctionalUseBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const predictedFunctionalUseBatchRequestSchema: Schema<PredictedFunctionalUseBatchRequest> =
  s.lazySchema(() =>
    s.object<PredictedFunctionalUseBatchRequest>(
      {
        ...predictedFunctionalUseBatchRequestProperties,
        cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
      },
      { additionalProperties: s.json() },
    ),
  );
