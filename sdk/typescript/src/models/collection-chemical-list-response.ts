import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  collectionChemicalFullResponseSchema,
  type CollectionChemicalFullResponse,
} from "./collection-chemical-full-response.js";

/** Keyset page of collection-chemical links */
export type CollectionChemicalListResponse = {
  /** Records in this page */
  data?: CollectionChemicalFullResponse[];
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

const collectionChemicalListResponseProperties: s.Shape<CollectionChemicalListResponse> = {
  data: s.optional(s.array(s.lazy(() => collectionChemicalFullResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const collectionChemicalListResponseInternalSchema: Schema<CollectionChemicalListResponse> =
  s.object<CollectionChemicalListResponse>(collectionChemicalListResponseProperties, {
    additionalProperties: s.json(),
  });

export const collectionChemicalListResponseSchema: Schema<CollectionChemicalListResponse> = s.lazySchema(() =>
  s.object<CollectionChemicalListResponse>(
    {
      ...collectionChemicalListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
