import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  productionUseDetailResponseSchema,
  type ProductionUseDetailResponse,
} from "./production-use-detail-response.js";

/** Keyset page of production use records */
export type ProductionUseListResponse = {
  data?: ProductionUseDetailResponse[];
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

const productionUseListResponseProperties: s.Shape<ProductionUseListResponse> = {
  data: s.optional(s.array(s.lazy(() => productionUseDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const productionUseListResponseInternalSchema: Schema<ProductionUseListResponse> =
  s.object<ProductionUseListResponse>(productionUseListResponseProperties, {
    additionalProperties: s.json(),
  });

export const productionUseListResponseSchema: Schema<ProductionUseListResponse> = s.lazySchema(() =>
  s.object<ProductionUseListResponse>(
    {
      ...productionUseListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
