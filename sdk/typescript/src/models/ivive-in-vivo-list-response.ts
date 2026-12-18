import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  iviveInVivoFullResponseSchema,
  type IviveInVivoFullResponse,
} from "./ivive-in-vivo-full-response.js";

/** Keyset page of in vivo records */
export type IviveInVivoListResponse = {
  data?: IviveInVivoFullResponse[];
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

const iviveInVivoListResponseProperties: s.Shape<IviveInVivoListResponse> = {
  data: s.optional(s.array(s.lazy(() => iviveInVivoFullResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const iviveInVivoListResponseInternalSchema: Schema<IviveInVivoListResponse> =
  s.object<IviveInVivoListResponse>(iviveInVivoListResponseProperties, { additionalProperties: s.json() });

export const iviveInVivoListResponseSchema: Schema<IviveInVivoListResponse> = s.lazySchema(() =>
  s.object<IviveInVivoListResponse>(
    {
      ...iviveInVivoListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
