import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request by cichem_id list */
export type EmissionCichemIdBatchRequest = {
  /** List of cichem_id values to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const emissionCichemIdBatchRequestProperties: s.Shape<EmissionCichemIdBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const emissionCichemIdBatchRequestInternalSchema: Schema<EmissionCichemIdBatchRequest> =
  s.object<EmissionCichemIdBatchRequest>(emissionCichemIdBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const emissionCichemIdBatchRequestSchema: Schema<EmissionCichemIdBatchRequest> = s.lazySchema(() =>
  s.object<EmissionCichemIdBatchRequest>(
    {
      ...emissionCichemIdBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
