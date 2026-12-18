import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { intakeSummaryResponseSchema, type IntakeSummaryResponse } from "./intake-summary-response.js";

/** Keyset page of exposure intake summary records */
export type IntakeSummaryListResponse = {
  data?: IntakeSummaryResponse[];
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

const intakeSummaryListResponseProperties: s.Shape<IntakeSummaryListResponse> = {
  data: s.optional(s.array(s.lazy(() => intakeSummaryResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const intakeSummaryListResponseInternalSchema: Schema<IntakeSummaryListResponse> =
  s.object<IntakeSummaryListResponse>(intakeSummaryListResponseProperties, {
    additionalProperties: s.json(),
  });

export const intakeSummaryListResponseSchema: Schema<IntakeSummaryListResponse> = s.lazySchema(() =>
  s.object<IntakeSummaryListResponse>(
    {
      ...intakeSummaryListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
