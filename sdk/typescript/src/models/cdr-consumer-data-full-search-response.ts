import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { cdrConsumerDataResponseSchema, type CdrConsumerDataResponse } from "./cdr-consumer-data-response.js";

/** Search response wrapper for CDR consumer data */
export type CdrConsumerDataFullSearchResponse = {
  /** CDR consumer data records */
  data?: CdrConsumerDataResponse[];
  /** Total number of matching records */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const cdrConsumerDataFullSearchResponseSchema: Schema<CdrConsumerDataFullSearchResponse> =
  s.object<CdrConsumerDataFullSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => cdrConsumerDataResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
