import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch search request for in vivo data by CiChem ID */
export type IviveInVivoBatchRequest = {
  /** List of Chemical Insights identifiers to search */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const iviveInVivoBatchRequestProperties: s.Shape<IviveInVivoBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const iviveInVivoBatchRequestInternalSchema: Schema<IviveInVivoBatchRequest> =
  s.object<IviveInVivoBatchRequest>(iviveInVivoBatchRequestProperties, { additionalProperties: s.json() });

export const iviveInVivoBatchRequestSchema: Schema<IviveInVivoBatchRequest> = s.lazySchema(() =>
  s.object<IviveInVivoBatchRequest>(
    {
      ...iviveInVivoBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
