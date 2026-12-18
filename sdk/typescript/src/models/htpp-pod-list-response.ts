import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { htppPodDetailResponseSchema, type HtppPodDetailResponse } from "./htpp-pod-detail-response.js";

/** Keyset page of HTPP POD records */
export type HtppPodListResponse = {
  data?: HtppPodDetailResponse[];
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

const htppPodListResponseProperties: s.Shape<HtppPodListResponse> = {
  data: s.optional(s.array(s.lazy(() => htppPodDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const htppPodListResponseInternalSchema: Schema<HtppPodListResponse> = s.object<HtppPodListResponse>(
  htppPodListResponseProperties,
  { additionalProperties: s.json() },
);

export const htppPodListResponseSchema: Schema<HtppPodListResponse> = s.lazySchema(() =>
  s.object<HtppPodListResponse>(
    {
      ...htppPodListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
