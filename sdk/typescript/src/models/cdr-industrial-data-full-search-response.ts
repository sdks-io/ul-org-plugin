import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  cdrIndustrialDataResponseSchema,
  type CdrIndustrialDataResponse,
} from "./cdr-industrial-data-response.js";

/** Search response wrapper for EPA CDR Industrial processing and use data */
export type CdrIndustrialDataFullSearchResponse = {
  /** EPA CDR Industrial processing and use data records */
  data?: CdrIndustrialDataResponse[];
  /** Total number of matching records */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const cdrIndustrialDataFullSearchResponseSchema: Schema<CdrIndustrialDataFullSearchResponse> =
  s.object<CdrIndustrialDataFullSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => cdrIndustrialDataResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
