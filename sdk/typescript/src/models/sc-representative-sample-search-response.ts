import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  scRepresentativeSampleResponseSchema,
  type ScRepresentativeSampleResponse,
} from "./sc-representative-sample-response.js";

/** Search response wrapper for sc representative sample */
export type ScRepresentativeSampleSearchResponse = {
  data?: ScRepresentativeSampleResponse[];
  total?: number;
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const scRepresentativeSampleSearchResponseSchema: Schema<ScRepresentativeSampleSearchResponse> =
  s.object<ScRepresentativeSampleSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => scRepresentativeSampleResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
