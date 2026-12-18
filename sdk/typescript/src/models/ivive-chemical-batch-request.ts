import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch search request for IVIVE chemicals */
export type IviveChemicalBatchRequest = {
  /** List of cichem_id values to search */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const iviveChemicalBatchRequestProperties: s.Shape<IviveChemicalBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const iviveChemicalBatchRequestInternalSchema: Schema<IviveChemicalBatchRequest> =
  s.object<IviveChemicalBatchRequest>(iviveChemicalBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const iviveChemicalBatchRequestSchema: Schema<IviveChemicalBatchRequest> = s.lazySchema(() =>
  s.object<IviveChemicalBatchRequest>(
    {
      ...iviveChemicalBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
