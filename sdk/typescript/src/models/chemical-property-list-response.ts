import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  chemicalPropertyDetailResponseSchema,
  type ChemicalPropertyDetailResponse,
} from "./chemical-property-detail-response.js";

/** Keyset page of raw chemical properties */
export type ChemicalPropertyListResponse = {
  /** Records in this page */
  data?: ChemicalPropertyDetailResponse[];
  /** Number of records in this page */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Effective page limit */
  limit?: number;
  /** Next cursor, or null on the last page */
  nextCursor?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const chemicalPropertyListResponseProperties: s.Shape<ChemicalPropertyListResponse> = {
  data: s.optional(s.array(s.lazy(() => chemicalPropertyDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const chemicalPropertyListResponseInternalSchema: Schema<ChemicalPropertyListResponse> =
  s.object<ChemicalPropertyListResponse>(chemicalPropertyListResponseProperties, {
    additionalProperties: s.json(),
  });

export const chemicalPropertyListResponseSchema: Schema<ChemicalPropertyListResponse> = s.lazySchema(() =>
  s.object<ChemicalPropertyListResponse>(
    {
      ...chemicalPropertyListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
