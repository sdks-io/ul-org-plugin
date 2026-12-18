import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { mcAllDataResponseSchema, type McAllDataResponse } from "./mc-all-data-response.js";

/** Keyset page of McAllData records */
export type McAllDataListResponse = {
  data?: McAllDataResponse[];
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

const mcAllDataListResponseProperties: s.Shape<McAllDataListResponse> = {
  data: s.optional(s.array(s.lazy(() => mcAllDataResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const mcAllDataListResponseInternalSchema: Schema<McAllDataListResponse> =
  s.object<McAllDataListResponse>(mcAllDataListResponseProperties, { additionalProperties: s.json() });

export const mcAllDataListResponseSchema: Schema<McAllDataListResponse> = s.lazySchema(() =>
  s.object<McAllDataListResponse>(
    {
      ...mcAllDataListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
