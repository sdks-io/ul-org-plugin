import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  mcSummaryListResponseInternalSchema,
  mcSummaryListResponseSchema,
  type McSummaryListResponse,
} from "../mc-summary-list-response.js";
import {
  mcSummaryNavigatorMcSumMedAc50SearchResponseSchema,
  type McSummaryNavigatorMcSumMedAc50SearchResponse,
} from "../mc-summary-navigator-mc-sum-med-ac50-search-response.js";

/**
 * Response for the mc bioactivity summary endpoint; the projection property selects the variant.
 */
export type McSummaryProjectionResponse =
  | (McSummaryListResponse & { projection: "list" })
  | (McSummaryNavigatorMcSumMedAc50SearchResponse & { projection: "cipher-mc-sum-med-ac50" });

export const mcSummaryProjectionResponseInternalSchema: Schema<McSummaryProjectionResponse> =
  s.discriminatedUnion<McSummaryProjectionResponse>("projection", {
    list: mcSummaryListResponseInternalSchema,
    "cipher-mc-sum-med-ac50": mcSummaryNavigatorMcSumMedAc50SearchResponseSchema,
  });

export const mcSummaryProjectionResponseSchema: Schema<McSummaryProjectionResponse> = s.lazySchema(() =>
  s.discriminatedUnion<McSummaryProjectionResponse>("projection", {
    list: mcSummaryListResponseSchema,
    "cipher-mc-sum-med-ac50": mcSummaryNavigatorMcSumMedAc50SearchResponseSchema,
  }),
);
