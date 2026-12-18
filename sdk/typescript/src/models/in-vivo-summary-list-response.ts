import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  inVivoSummaryDetailResponseSchema,
  type InVivoSummaryDetailResponse,
} from "./in-vivo-summary-detail-response.js";

/** Keyset page of in vivo summary records */
export type InVivoSummaryListResponse = {
  data?: InVivoSummaryDetailResponse[];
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

const inVivoSummaryListResponseProperties: s.Shape<InVivoSummaryListResponse> = {
  data: s.optional(s.array(s.lazy(() => inVivoSummaryDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const inVivoSummaryListResponseInternalSchema: Schema<InVivoSummaryListResponse> =
  s.object<InVivoSummaryListResponse>(inVivoSummaryListResponseProperties, {
    additionalProperties: s.json(),
  });

export const inVivoSummaryListResponseSchema: Schema<InVivoSummaryListResponse> = s.lazySchema(() =>
  s.object<InVivoSummaryListResponse>(
    {
      ...inVivoSummaryListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
