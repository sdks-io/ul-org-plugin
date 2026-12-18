import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  assayListSummaryResponseSchema,
  type AssayListSummaryResponse,
} from "./assay-list-summary-response.js";

/** Search response wrapper for assay lists */
export type AssayListSearchResponse = {
  data?: AssayListSummaryResponse[];
  total?: number;
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const assayListSearchResponseSchema: Schema<AssayListSearchResponse> =
  s.object<AssayListSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => assayListSummaryResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
