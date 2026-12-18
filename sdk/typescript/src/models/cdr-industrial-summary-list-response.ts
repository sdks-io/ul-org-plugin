import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  cdrIndustrialSummaryResponseSchema,
  type CdrIndustrialSummaryResponse,
} from "./cdr-industrial-summary-response.js";

/** Keyset page of CDR industrial summary records */
export type CdrIndustrialSummaryListResponse = {
  data?: CdrIndustrialSummaryResponse[];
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

const cdrIndustrialSummaryListResponseProperties: s.Shape<CdrIndustrialSummaryListResponse> = {
  data: s.optional(s.array(s.lazy(() => cdrIndustrialSummaryResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const cdrIndustrialSummaryListResponseInternalSchema: Schema<CdrIndustrialSummaryListResponse> =
  s.object<CdrIndustrialSummaryListResponse>(cdrIndustrialSummaryListResponseProperties, {
    additionalProperties: s.json(),
  });

export const cdrIndustrialSummaryListResponseSchema: Schema<CdrIndustrialSummaryListResponse> = s.lazySchema(
  () =>
    s.object<CdrIndustrialSummaryListResponse>(
      {
        ...cdrIndustrialSummaryListResponseProperties,
        limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
      },
      { additionalProperties: s.json() },
    ),
);
