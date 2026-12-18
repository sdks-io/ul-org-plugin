import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  minimumBioactivityResponseSchema,
  type MinimumBioactivityResponse,
} from "./minimum-bioactivity-response.js";

/** Search response wrapper for minimum bioactivity */
export type MinimumBioactivitySearchResponse = {
  data?: MinimumBioactivityResponse[];
  total?: number;
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const minimumBioactivitySearchResponseSchema: Schema<MinimumBioactivitySearchResponse> =
  s.object<MinimumBioactivitySearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => minimumBioactivityResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
