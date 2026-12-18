import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivitySummaryAssayListResponseSchema,
  type BioactivitySummaryAssayListResponse,
} from "./bioactivity-summary-assay-list-response.js";

/** Search response wrapper for bioactivity-summary-by-assay-list */
export type BioactivitySummaryAssayListSearchResponse = {
  data?: BioactivitySummaryAssayListResponse[];
  total?: number;
  suggestions?: string[];
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivitySummaryAssayListSearchResponseSchema: Schema<BioactivitySummaryAssayListSearchResponse> =
  s.object<BioactivitySummaryAssayListSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => bioactivitySummaryAssayListResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
