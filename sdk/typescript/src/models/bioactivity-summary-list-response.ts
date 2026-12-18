import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivitySummaryEntryResponseSchema,
  type BioactivitySummaryEntryResponse,
} from "./bioactivity-summary-entry-response.js";

/** Keyset page of BioactivitySummary records */
export type BioactivitySummaryListResponse = {
  data?: BioactivitySummaryEntryResponse[];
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

const bioactivitySummaryListResponseProperties: s.Shape<BioactivitySummaryListResponse> = {
  data: s.optional(s.array(s.lazy(() => bioactivitySummaryEntryResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const bioactivitySummaryListResponseInternalSchema: Schema<BioactivitySummaryListResponse> =
  s.object<BioactivitySummaryListResponse>(bioactivitySummaryListResponseProperties, {
    additionalProperties: s.json(),
  });

export const bioactivitySummaryListResponseSchema: Schema<BioactivitySummaryListResponse> = s.lazySchema(() =>
  s.object<BioactivitySummaryListResponse>(
    {
      ...bioactivitySummaryListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
