import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type CdrIndustrialSummaryBatchRequest = {
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const cdrIndustrialSummaryBatchRequestProperties: s.Shape<CdrIndustrialSummaryBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const cdrIndustrialSummaryBatchRequestInternalSchema: Schema<CdrIndustrialSummaryBatchRequest> =
  s.object<CdrIndustrialSummaryBatchRequest>(cdrIndustrialSummaryBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const cdrIndustrialSummaryBatchRequestSchema: Schema<CdrIndustrialSummaryBatchRequest> = s.lazySchema(
  () =>
    s.object<CdrIndustrialSummaryBatchRequest>(
      {
        ...cdrIndustrialSummaryBatchRequestProperties,
        cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
      },
      { additionalProperties: s.json() },
    ),
);
