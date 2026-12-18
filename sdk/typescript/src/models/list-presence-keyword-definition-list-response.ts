import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  listPresenceKeywordDefinitionDetailResponseSchema,
  type ListPresenceKeywordDefinitionDetailResponse,
} from "./list-presence-keyword-definition-detail-response.js";

/** Keyset page of list presence keyword definitions */
export type ListPresenceKeywordDefinitionListResponse = {
  data?: ListPresenceKeywordDefinitionDetailResponse[];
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

const listPresenceKeywordDefinitionListResponseProperties: s.Shape<ListPresenceKeywordDefinitionListResponse> =
  {
    data: s.optional(s.array(s.lazy(() => listPresenceKeywordDefinitionDetailResponseSchema))),
    total: s.optional(s.int()),
    suggestions: s.optional(s.array(s.string())),
    limit: s.optional(s.int()),
    nextCursor: s.optionalNullable(s.string()),
  };

export const listPresenceKeywordDefinitionListResponseInternalSchema: Schema<ListPresenceKeywordDefinitionListResponse> =
  s.object<ListPresenceKeywordDefinitionListResponse>(listPresenceKeywordDefinitionListResponseProperties, {
    additionalProperties: s.json(),
  });

export const listPresenceKeywordDefinitionListResponseSchema: Schema<ListPresenceKeywordDefinitionListResponse> =
  s.lazySchema(() =>
    s.object<ListPresenceKeywordDefinitionListResponse>(
      {
        ...listPresenceKeywordDefinitionListResponseProperties,
        limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
      },
      { additionalProperties: s.json() },
    ),
  );
