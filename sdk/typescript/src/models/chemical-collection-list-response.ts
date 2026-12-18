import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  chemicalCollectionCatalogFullResponseSchema,
  type ChemicalCollectionCatalogFullResponse,
} from "./chemical-collection-catalog-full-response.js";

/** Keyset page of collections */
export type ChemicalCollectionListResponse = {
  /** Records in this page */
  data?: ChemicalCollectionCatalogFullResponse[];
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

const chemicalCollectionListResponseProperties: s.Shape<ChemicalCollectionListResponse> = {
  data: s.optional(s.array(s.lazy(() => chemicalCollectionCatalogFullResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const chemicalCollectionListResponseInternalSchema: Schema<ChemicalCollectionListResponse> =
  s.object<ChemicalCollectionListResponse>(chemicalCollectionListResponseProperties, {
    additionalProperties: s.json(),
  });

export const chemicalCollectionListResponseSchema: Schema<ChemicalCollectionListResponse> = s.lazySchema(() =>
  s.object<ChemicalCollectionListResponse>(
    {
      ...chemicalCollectionListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
