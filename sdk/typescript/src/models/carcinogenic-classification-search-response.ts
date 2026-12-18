import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  carcinogenicClassificationResponseSchema,
  type CarcinogenicClassificationResponse,
} from "./carcinogenic-classification-response.js";

/** Search response wrapper for carcinogenic classification */
export type CarcinogenicClassificationSearchResponse = {
  /** Carcinogenic classification search results */
  data?: CarcinogenicClassificationResponse[];
  /** Total number of results */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const carcinogenicClassificationSearchResponseSchema: Schema<CarcinogenicClassificationSearchResponse> =
  s.object<CarcinogenicClassificationSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => carcinogenicClassificationResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
