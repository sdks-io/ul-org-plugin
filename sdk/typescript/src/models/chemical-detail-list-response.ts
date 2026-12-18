import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  chemicalDetailFullResponseSchema,
  type ChemicalDetailFullResponse,
} from "./chemical-detail-full-response.js";

/** Keyset page of chemical details */
export type ChemicalDetailListResponse = {
  /** Records in this page */
  data?: ChemicalDetailFullResponse[];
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

const chemicalDetailListResponseProperties: s.Shape<ChemicalDetailListResponse> = {
  data: s.optional(s.array(s.lazy(() => chemicalDetailFullResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const chemicalDetailListResponseInternalSchema: Schema<ChemicalDetailListResponse> =
  s.object<ChemicalDetailListResponse>(chemicalDetailListResponseProperties, {
    additionalProperties: s.json(),
  });

export const chemicalDetailListResponseSchema: Schema<ChemicalDetailListResponse> = s.lazySchema(() =>
  s.object<ChemicalDetailListResponse>(
    {
      ...chemicalDetailListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
