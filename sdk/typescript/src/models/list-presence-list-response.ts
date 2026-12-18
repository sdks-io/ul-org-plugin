import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { listPresenceResponseSchema, type ListPresenceResponse } from "./list-presence-response.js";

/** Keyset page of list presence records */
export type ListPresenceListResponse = {
  data?: ListPresenceResponse[];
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

const listPresenceListResponseProperties: s.Shape<ListPresenceListResponse> = {
  data: s.optional(s.array(s.lazy(() => listPresenceResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const listPresenceListResponseInternalSchema: Schema<ListPresenceListResponse> =
  s.object<ListPresenceListResponse>(listPresenceListResponseProperties, { additionalProperties: s.json() });

export const listPresenceListResponseSchema: Schema<ListPresenceListResponse> = s.lazySchema(() =>
  s.object<ListPresenceListResponse>(
    {
      ...listPresenceListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
