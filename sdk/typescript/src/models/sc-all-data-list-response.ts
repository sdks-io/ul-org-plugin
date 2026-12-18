import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { scAllDataResponseSchema, type ScAllDataResponse } from "./sc-all-data-response.js";

/** Keyset page of ScAllData records */
export type ScAllDataListResponse = {
  data?: ScAllDataResponse[];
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

const scAllDataListResponseProperties: s.Shape<ScAllDataListResponse> = {
  data: s.optional(s.array(s.lazy(() => scAllDataResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const scAllDataListResponseInternalSchema: Schema<ScAllDataListResponse> =
  s.object<ScAllDataListResponse>(scAllDataListResponseProperties, { additionalProperties: s.json() });

export const scAllDataListResponseSchema: Schema<ScAllDataListResponse> = s.lazySchema(() =>
  s.object<ScAllDataListResponse>(
    {
      ...scAllDataListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
