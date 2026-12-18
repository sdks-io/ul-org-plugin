import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { scAllDataResponseSchema, type ScAllDataResponse } from "./sc-all-data-response.js";

/** Search response wrapper for sc all data */
export type ScAllDataSearchResponse = {
  data?: ScAllDataResponse[];
  total?: number;
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const scAllDataSearchResponseSchema: Schema<ScAllDataSearchResponse> =
  s.object<ScAllDataSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => scAllDataResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
