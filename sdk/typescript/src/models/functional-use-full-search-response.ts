import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { functionalUseResponseSchema, type FunctionalUseResponse } from "./functional-use-response.js";

/** Search response wrapper for functional use */
export type FunctionalUseFullSearchResponse = {
  /** Functional use records */
  data?: FunctionalUseResponse[];
  /** Total number of matching records */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const functionalUseFullSearchResponseSchema: Schema<FunctionalUseFullSearchResponse> =
  s.object<FunctionalUseFullSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => functionalUseResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
