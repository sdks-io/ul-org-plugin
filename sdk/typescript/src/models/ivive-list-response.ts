import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { iviveFullResponseSchema, type IviveFullResponse } from "./ivive-full-response.js";

/** Keyset page of IVIVE records */
export type IviveListResponse = {
  data?: IviveFullResponse[];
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

const iviveListResponseProperties: s.Shape<IviveListResponse> = {
  data: s.optional(s.array(s.lazy(() => iviveFullResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const iviveListResponseInternalSchema: Schema<IviveListResponse> = s.object<IviveListResponse>(
  iviveListResponseProperties,
  { additionalProperties: s.json() },
);

export const iviveListResponseSchema: Schema<IviveListResponse> = s.lazySchema(() =>
  s.object<IviveListResponse>(
    {
      ...iviveListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
