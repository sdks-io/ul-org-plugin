import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  htppFeatureDetailResponseSchema,
  type HtppFeatureDetailResponse,
} from "./htpp-feature-detail-response.js";

/** Keyset page of HTPP feature records */
export type HtppFeatureListResponse = {
  data?: HtppFeatureDetailResponse[];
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

const htppFeatureListResponseProperties: s.Shape<HtppFeatureListResponse> = {
  data: s.optional(s.array(s.lazy(() => htppFeatureDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const htppFeatureListResponseInternalSchema: Schema<HtppFeatureListResponse> =
  s.object<HtppFeatureListResponse>(htppFeatureListResponseProperties, { additionalProperties: s.json() });

export const htppFeatureListResponseSchema: Schema<HtppFeatureListResponse> = s.lazySchema(() =>
  s.object<HtppFeatureListResponse>(
    {
      ...htppFeatureListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
