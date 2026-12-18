import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  assayListSummaryResponseSchema,
  type AssayListSummaryResponse,
} from "./assay-list-summary-response.js";

/** Keyset page of AssayLists records */
export type AssayListListResponse = {
  data?: AssayListSummaryResponse[];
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

const assayListListResponseProperties: s.Shape<AssayListListResponse> = {
  data: s.optional(s.array(s.lazy(() => assayListSummaryResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const assayListListResponseInternalSchema: Schema<AssayListListResponse> =
  s.object<AssayListListResponse>(assayListListResponseProperties, { additionalProperties: s.json() });

export const assayListListResponseSchema: Schema<AssayListListResponse> = s.lazySchema(() =>
  s.object<AssayListListResponse>(
    {
      ...assayListListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
