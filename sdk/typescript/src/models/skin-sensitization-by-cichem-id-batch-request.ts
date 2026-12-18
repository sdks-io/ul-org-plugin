import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for skin sensitization by cichem_id */
export type SkinSensitizationByCichemIdBatchRequest = {
  /** List of cichem_id values (required, non-empty) */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const skinSensitizationByCichemIdBatchRequestProperties: s.Shape<SkinSensitizationByCichemIdBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const skinSensitizationByCichemIdBatchRequestInternalSchema: Schema<SkinSensitizationByCichemIdBatchRequest> =
  s.object<SkinSensitizationByCichemIdBatchRequest>(skinSensitizationByCichemIdBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const skinSensitizationByCichemIdBatchRequestSchema: Schema<SkinSensitizationByCichemIdBatchRequest> =
  s.lazySchema(() =>
    s.object<SkinSensitizationByCichemIdBatchRequest>(
      {
        ...skinSensitizationByCichemIdBatchRequestProperties,
        cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
      },
      { additionalProperties: s.json() },
    ),
  );
