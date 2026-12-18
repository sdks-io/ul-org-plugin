import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  mcSummaryAssayListResponseSchema,
  type McSummaryAssayListResponse,
} from "./mc-summary-assay-list-response.js";

/** Search response wrapper for mc bioactivity summary by assay list */
export type McSummaryAssayListSearchResponse = {
  data?: McSummaryAssayListResponse[];
  total?: number;
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const mcSummaryAssayListSearchResponseSchema: Schema<McSummaryAssayListSearchResponse> =
  s.object<McSummaryAssayListSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => mcSummaryAssayListResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
