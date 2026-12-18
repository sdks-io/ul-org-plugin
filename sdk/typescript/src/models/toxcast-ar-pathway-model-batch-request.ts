import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for ToxCast AR pathway model by cichem_id list */
export type ToxcastArPathwayModelBatchRequest = {
  /** List of cichem_id values to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const toxcastArPathwayModelBatchRequestProperties: s.Shape<ToxcastArPathwayModelBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const toxcastArPathwayModelBatchRequestInternalSchema: Schema<ToxcastArPathwayModelBatchRequest> =
  s.object<ToxcastArPathwayModelBatchRequest>(toxcastArPathwayModelBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const toxcastArPathwayModelBatchRequestSchema: Schema<ToxcastArPathwayModelBatchRequest> =
  s.lazySchema(() =>
    s.object<ToxcastArPathwayModelBatchRequest>(
      {
        ...toxcastArPathwayModelBatchRequestProperties,
        cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
      },
      { additionalProperties: s.json() },
    ),
  );
