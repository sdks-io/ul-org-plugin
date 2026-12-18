import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for ToxCast ER pathway model by cichem_id list */
export type ToxcastErPathwayModelBatchRequest = {
  /** List of cichem_id values to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const toxcastErPathwayModelBatchRequestProperties: s.Shape<ToxcastErPathwayModelBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const toxcastErPathwayModelBatchRequestInternalSchema: Schema<ToxcastErPathwayModelBatchRequest> =
  s.object<ToxcastErPathwayModelBatchRequest>(toxcastErPathwayModelBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const toxcastErPathwayModelBatchRequestSchema: Schema<ToxcastErPathwayModelBatchRequest> =
  s.lazySchema(() =>
    s.object<ToxcastErPathwayModelBatchRequest>(
      {
        ...toxcastErPathwayModelBatchRequestProperties,
        cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
      },
      { additionalProperties: s.json() },
    ),
  );
