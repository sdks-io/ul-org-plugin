import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivitySummaryAssayListResponseSchema,
  type BioactivitySummaryAssayListResponse,
} from "./bioactivity-summary-assay-list-response.js";

/** Keyset page of BioactivitySummaryAssayList records */
export type BioactivitySummaryAssayListListResponse = {
  data?: BioactivitySummaryAssayListResponse[];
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

const bioactivitySummaryAssayListListResponseProperties: s.Shape<BioactivitySummaryAssayListListResponse> = {
  data: s.optional(s.array(s.lazy(() => bioactivitySummaryAssayListResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const bioactivitySummaryAssayListListResponseInternalSchema: Schema<BioactivitySummaryAssayListListResponse> =
  s.object<BioactivitySummaryAssayListListResponse>(bioactivitySummaryAssayListListResponseProperties, {
    additionalProperties: s.json(),
  });

export const bioactivitySummaryAssayListListResponseSchema: Schema<BioactivitySummaryAssayListListResponse> =
  s.lazySchema(() =>
    s.object<BioactivitySummaryAssayListListResponse>(
      {
        ...bioactivitySummaryAssayListListResponseProperties,
        limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
      },
      { additionalProperties: s.json() },
    ),
  );
