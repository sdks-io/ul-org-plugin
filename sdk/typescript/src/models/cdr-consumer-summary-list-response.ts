import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  cdrConsumerSummaryResponseSchema,
  type CdrConsumerSummaryResponse,
} from "./cdr-consumer-summary-response.js";

/** Keyset page of CDR consumer summary records */
export type CdrConsumerSummaryListResponse = {
  data?: CdrConsumerSummaryResponse[];
  /** Number of records in this page */
  total?: number;
  suggestions?: string[];
  /** Effective page limit */
  limit?: number;
  /** Next cursor, or null on the last page */
  nextCursor?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const cdrConsumerSummaryListResponseProperties: s.Shape<CdrConsumerSummaryListResponse> = {
  data: s.optional(s.array(s.lazy(() => cdrConsumerSummaryResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const cdrConsumerSummaryListResponseInternalSchema: Schema<CdrConsumerSummaryListResponse> =
  s.object<CdrConsumerSummaryListResponse>(cdrConsumerSummaryListResponseProperties, {
    additionalProperties: s.json(),
  });

export const cdrConsumerSummaryListResponseSchema: Schema<CdrConsumerSummaryListResponse> = s.lazySchema(() =>
  s.object<CdrConsumerSummaryListResponse>(
    {
      ...cdrConsumerSummaryListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
