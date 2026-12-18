import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  scSummaryAssayListResponseSchema,
  type ScSummaryAssayListResponse,
} from "./sc-summary-assay-list-response.js";

/** Search response wrapper for sc bioactivity summary by assay list */
export type ScSummaryAssayListSearchResponse = {
  data?: ScSummaryAssayListResponse[];
  total?: number;
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const scSummaryAssayListSearchResponseSchema: Schema<ScSummaryAssayListSearchResponse> =
  s.object<ScSummaryAssayListSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => scSummaryAssayListResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
