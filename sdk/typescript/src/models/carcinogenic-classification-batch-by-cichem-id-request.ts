import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for carcinogenic classification by cichem_id */
export type CarcinogenicClassificationBatchByCichemIdRequest = {
  /** List of cichem_id values (required, non-empty) */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const carcinogenicClassificationBatchByCichemIdRequestProperties: s.Shape<CarcinogenicClassificationBatchByCichemIdRequest> =
  {
    cichemIds: s.array(s.string()),
  };

export const carcinogenicClassificationBatchByCichemIdRequestInternalSchema: Schema<CarcinogenicClassificationBatchByCichemIdRequest> =
  s.object<CarcinogenicClassificationBatchByCichemIdRequest>(
    carcinogenicClassificationBatchByCichemIdRequestProperties,
    { additionalProperties: s.json() },
  );

export const carcinogenicClassificationBatchByCichemIdRequestSchema: Schema<CarcinogenicClassificationBatchByCichemIdRequest> =
  s.lazySchema(() =>
    s.object<CarcinogenicClassificationBatchByCichemIdRequest>(
      {
        ...carcinogenicClassificationBatchByCichemIdRequestProperties,
        cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
      },
      { additionalProperties: s.json() },
    ),
  );
