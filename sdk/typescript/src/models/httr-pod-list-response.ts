import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { httrPodDetailResponseSchema, type HttrPodDetailResponse } from "./httr-pod-detail-response.js";

/** Keyset page of HTTR POD records */
export type HttrPodListResponse = {
  data?: HttrPodDetailResponse[];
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

const httrPodListResponseProperties: s.Shape<HttrPodListResponse> = {
  data: s.optional(s.array(s.lazy(() => httrPodDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const httrPodListResponseInternalSchema: Schema<HttrPodListResponse> = s.object<HttrPodListResponse>(
  httrPodListResponseProperties,
  { additionalProperties: s.json() },
);

export const httrPodListResponseSchema: Schema<HttrPodListResponse> = s.lazySchema(() =>
  s.object<HttrPodListResponse>(
    {
      ...httrPodListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
