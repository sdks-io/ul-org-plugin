import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  sampleSummaryDetailResponseSchema,
  type SampleSummaryDetailResponse,
} from "./sample-summary-detail-response.js";

/** Keyset page of sample summaries records */
export type SampleSummaryListResponse = {
  data?: SampleSummaryDetailResponse[];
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

const sampleSummaryListResponseProperties: s.Shape<SampleSummaryListResponse> = {
  data: s.optional(s.array(s.lazy(() => sampleSummaryDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const sampleSummaryListResponseInternalSchema: Schema<SampleSummaryListResponse> =
  s.object<SampleSummaryListResponse>(sampleSummaryListResponseProperties, {
    additionalProperties: s.json(),
  });

export const sampleSummaryListResponseSchema: Schema<SampleSummaryListResponse> = s.lazySchema(() =>
  s.object<SampleSummaryListResponse>(
    {
      ...sampleSummaryListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
