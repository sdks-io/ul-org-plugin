import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  listPresenceKeywordDefinitionDetailResponseSchema,
  type ListPresenceKeywordDefinitionDetailResponse,
} from "./list-presence-keyword-definition-detail-response.js";

/** List presence keyword definition search results */
export type ListPresenceKeywordDefinitionDetailSearchResponse = {
  /** List of list presence keyword definition records */
  data?: ListPresenceKeywordDefinitionDetailResponse[];
  /** Total number of matching records */
  total?: number;
  /** Suggested alternatives or corrections */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const listPresenceKeywordDefinitionDetailSearchResponseSchema: Schema<ListPresenceKeywordDefinitionDetailSearchResponse> =
  s.object<ListPresenceKeywordDefinitionDetailSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => listPresenceKeywordDefinitionDetailResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
