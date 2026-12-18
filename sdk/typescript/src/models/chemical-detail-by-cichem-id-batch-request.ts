import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request by cichem_id */
export type ChemicalDetailByCichemIdBatchRequest = {
  /** List of cichem_id values (required, non-empty, at most the documented maximum) */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const chemicalDetailByCichemIdBatchRequestProperties: s.Shape<ChemicalDetailByCichemIdBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const chemicalDetailByCichemIdBatchRequestInternalSchema: Schema<ChemicalDetailByCichemIdBatchRequest> =
  s.object<ChemicalDetailByCichemIdBatchRequest>(chemicalDetailByCichemIdBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const chemicalDetailByCichemIdBatchRequestSchema: Schema<ChemicalDetailByCichemIdBatchRequest> =
  s.lazySchema(() =>
    s.object<ChemicalDetailByCichemIdBatchRequest>(
      {
        ...chemicalDetailByCichemIdBatchRequestProperties,
        cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
      },
      { additionalProperties: s.json() },
    ),
  );
