import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  predictedFunctionalUseResponseSchema,
  type PredictedFunctionalUseResponse,
} from "./predicted-functional-use-response.js";

/** Search response wrapper for predicted functional use */
export type PredictedFunctionalUseFullSearchResponse = {
  /** Predicted functional use records */
  data?: PredictedFunctionalUseResponse[];
  /** Total number of matching records */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const predictedFunctionalUseFullSearchResponseSchema: Schema<PredictedFunctionalUseFullSearchResponse> =
  s.object<PredictedFunctionalUseFullSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => predictedFunctionalUseResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
