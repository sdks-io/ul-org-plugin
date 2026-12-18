import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  scSummaryAssayListResponseSchema,
  type ScSummaryAssayListResponse,
} from "./sc-summary-assay-list-response.js";

/** Keyset page of ScSummaryAssayList records */
export type ScSummaryAssayListListResponse = {
  data?: ScSummaryAssayListResponse[];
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

const scSummaryAssayListListResponseProperties: s.Shape<ScSummaryAssayListListResponse> = {
  data: s.optional(s.array(s.lazy(() => scSummaryAssayListResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const scSummaryAssayListListResponseInternalSchema: Schema<ScSummaryAssayListListResponse> =
  s.object<ScSummaryAssayListListResponse>(scSummaryAssayListListResponseProperties, {
    additionalProperties: s.json(),
  });

export const scSummaryAssayListListResponseSchema: Schema<ScSummaryAssayListListResponse> = s.lazySchema(() =>
  s.object<ScSummaryAssayListListResponse>(
    {
      ...scSummaryAssayListListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
