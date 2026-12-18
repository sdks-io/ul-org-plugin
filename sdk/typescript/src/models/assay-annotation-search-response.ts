import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  assayAnnotationSummaryResponseSchema,
  type AssayAnnotationSummaryResponse,
} from "./assay-annotation-summary-response.js";

/** Search response wrapper for assay annotations */
export type AssayAnnotationSearchResponse = {
  data?: AssayAnnotationSummaryResponse[];
  total?: number;
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const assayAnnotationSearchResponseSchema: Schema<AssayAnnotationSearchResponse> =
  s.object<AssayAnnotationSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => assayAnnotationSummaryResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
