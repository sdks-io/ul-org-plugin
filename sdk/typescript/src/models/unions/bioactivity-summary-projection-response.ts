import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  bioactivitySummaryCipherAssaySummarySearchResponseSchema,
  type BioactivitySummaryCipherAssaySummarySearchResponse,
} from "../bioactivity-summary-cipher-assay-summary-search-response.js";
import {
  bioactivitySummaryEntrySearchResponseSchema,
  type BioactivitySummaryEntrySearchResponse,
} from "../bioactivity-summary-entry-search-response.js";
import {
  bioactivitySummaryNavigatorTaExecSumSearchResponseSchema,
  type BioactivitySummaryNavigatorTaExecSumSearchResponse,
} from "../bioactivity-summary-navigator-ta-exec-sum-search-response.js";

/** Response for the bioactivity summary endpoint; the projection property selects the variant. */
export type BioactivitySummaryProjectionResponse =
  | (BioactivitySummaryEntrySearchResponse & { projection: "detail" })
  | (BioactivitySummaryNavigatorTaExecSumSearchResponse & { projection: "cipher-ta-exec-sum" })
  | (BioactivitySummaryCipherAssaySummarySearchResponse & { projection: "cipher-assay-summary" });

export const bioactivitySummaryProjectionResponseSchema: Schema<BioactivitySummaryProjectionResponse> =
  s.discriminatedUnion<BioactivitySummaryProjectionResponse>("projection", {
    detail: bioactivitySummaryEntrySearchResponseSchema,
    "cipher-ta-exec-sum": bioactivitySummaryNavigatorTaExecSumSearchResponseSchema,
    "cipher-assay-summary": bioactivitySummaryCipherAssaySummarySearchResponseSchema,
  });
