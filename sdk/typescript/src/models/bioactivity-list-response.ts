import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivitySummaryResponseSchema,
  type BioactivitySummaryResponse,
} from "./bioactivity-summary-response.js";

/** Keyset page of Bioactivity records */
export type BioactivityListResponse = {
  data?: BioactivitySummaryResponse[];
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

const bioactivityListResponseProperties: s.Shape<BioactivityListResponse> = {
  data: s.optional(s.array(s.lazy(() => bioactivitySummaryResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const bioactivityListResponseInternalSchema: Schema<BioactivityListResponse> =
  s.object<BioactivityListResponse>(bioactivityListResponseProperties, { additionalProperties: s.json() });

export const bioactivityListResponseSchema: Schema<BioactivityListResponse> = s.lazySchema(() =>
  s.object<BioactivityListResponse>(
    {
      ...bioactivityListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
