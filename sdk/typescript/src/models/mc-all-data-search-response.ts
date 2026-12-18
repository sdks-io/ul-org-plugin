import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { mcAllDataResponseSchema, type McAllDataResponse } from "./mc-all-data-response.js";

/** Search response wrapper for mc all data */
export type McAllDataSearchResponse = {
  data?: McAllDataResponse[];
  total?: number;
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const mcAllDataSearchResponseSchema: Schema<McAllDataSearchResponse> =
  s.object<McAllDataSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => mcAllDataResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
