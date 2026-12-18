import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type CdrIndustrialDataBatchRequest = {
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const cdrIndustrialDataBatchRequestProperties: s.Shape<CdrIndustrialDataBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const cdrIndustrialDataBatchRequestInternalSchema: Schema<CdrIndustrialDataBatchRequest> =
  s.object<CdrIndustrialDataBatchRequest>(cdrIndustrialDataBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const cdrIndustrialDataBatchRequestSchema: Schema<CdrIndustrialDataBatchRequest> = s.lazySchema(() =>
  s.object<CdrIndustrialDataBatchRequest>(
    {
      ...cdrIndustrialDataBatchRequestProperties,
      cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
    },
    { additionalProperties: s.json() },
  ),
);
