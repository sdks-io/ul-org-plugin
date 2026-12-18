import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  mcRepresentativeSampleResponseSchema,
  type McRepresentativeSampleResponse,
} from "./mc-representative-sample-response.js";

/** Search response wrapper for mc representative sample */
export type McRepresentativeSampleSearchResponse = {
  data?: McRepresentativeSampleResponse[];
  total?: number;
  suggestions?: string[];
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const mcRepresentativeSampleSearchResponseSchema: Schema<McRepresentativeSampleSearchResponse> =
  s.object<McRepresentativeSampleSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => mcRepresentativeSampleResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
