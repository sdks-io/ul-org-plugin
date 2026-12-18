import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { mcSummaryResponseSchema, type McSummaryResponse } from "./mc-summary-response.js";

/** Keyset page of McSummary records */
export type McSummaryListResponse = {
  data?: McSummaryResponse[];
  /** Number of records in this page */
  total?: number;
  suggestions?: string[];
  /** Effective page limit */
  limit?: number;
  /** Next cursor, or null on the last page */
  nextCursor?: string | null;
  /** @default "list" */
  projection?: "list";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const mcSummaryListResponseProperties: s.Shape<McSummaryListResponse> = {
  data: s.optional(s.array(s.lazy(() => mcSummaryResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
  projection: s.defaulted(s.literal("list"), "list"),
};

export const mcSummaryListResponseInternalSchema: Schema<McSummaryListResponse> =
  s.object<McSummaryListResponse>(mcSummaryListResponseProperties, { additionalProperties: s.json() });

export const mcSummaryListResponseSchema: Schema<McSummaryListResponse> = s.lazySchema(() =>
  s.object<McSummaryListResponse>(
    {
      ...mcSummaryListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
