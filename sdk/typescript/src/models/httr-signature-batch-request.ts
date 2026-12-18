import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for HTTR signatures by CiChem ID */
export type HttrSignatureBatchRequest = {
  /** List of CiChem IDs to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const httrSignatureBatchRequestProperties: s.Shape<HttrSignatureBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const httrSignatureBatchRequestInternalSchema: Schema<HttrSignatureBatchRequest> =
  s.object<HttrSignatureBatchRequest>(httrSignatureBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const httrSignatureBatchRequestSchema: Schema<HttrSignatureBatchRequest> = s.lazySchema(() =>
  s.object<HttrSignatureBatchRequest>(
    {
      ...httrSignatureBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
