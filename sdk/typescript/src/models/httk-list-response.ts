import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { httkFullResponseSchema, type HttkFullResponse } from "./httk-full-response.js";

/** Keyset page of HTTK records */
export type HttkListResponse = {
  data?: HttkFullResponse[];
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

const httkListResponseProperties: s.Shape<HttkListResponse> = {
  data: s.optional(s.array(s.lazy(() => httkFullResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const httkListResponseInternalSchema: Schema<HttkListResponse> = s.object<HttkListResponse>(
  httkListResponseProperties,
  { additionalProperties: s.json() },
);

export const httkListResponseSchema: Schema<HttkListResponse> = s.lazySchema(() =>
  s.object<HttkListResponse>(
    {
      ...httkListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
