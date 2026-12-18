import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  mcSummaryAssayListResponseSchema,
  type McSummaryAssayListResponse,
} from "./mc-summary-assay-list-response.js";

/** Keyset page of McSummaryAssayList records */
export type McSummaryAssayListListResponse = {
  data?: McSummaryAssayListResponse[];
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

const mcSummaryAssayListListResponseProperties: s.Shape<McSummaryAssayListListResponse> = {
  data: s.optional(s.array(s.lazy(() => mcSummaryAssayListResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const mcSummaryAssayListListResponseInternalSchema: Schema<McSummaryAssayListListResponse> =
  s.object<McSummaryAssayListListResponse>(mcSummaryAssayListListResponseProperties, {
    additionalProperties: s.json(),
  });

export const mcSummaryAssayListListResponseSchema: Schema<McSummaryAssayListListResponse> = s.lazySchema(() =>
  s.object<McSummaryAssayListListResponse>(
    {
      ...mcSummaryAssayListListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
