import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { listPresenceResponseSchema, type ListPresenceResponse } from "./list-presence-response.js";

/** Search response wrapper for list presence */
export type ListPresenceFullSearchResponse = {
  /** List presence records */
  data?: ListPresenceResponse[];
  /** Total number of matching records */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const listPresenceFullSearchResponseSchema: Schema<ListPresenceFullSearchResponse> =
  s.object<ListPresenceFullSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => listPresenceResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
