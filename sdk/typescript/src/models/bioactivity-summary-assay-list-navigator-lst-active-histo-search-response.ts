import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivitySummaryAssayListNavigatorLstActiveHistoResponseSchema,
  type BioactivitySummaryAssayListNavigatorLstActiveHistoResponse,
} from "./bioactivity-summary-assay-list-navigator-lst-active-histo-response.js";

/**
 * Search response wrapper for the cipher-lst-active-histo projection of bioactivity summary by
 * assay list
 */
export type BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse = {
  data?: BioactivitySummaryAssayListNavigatorLstActiveHistoResponse[];
  total?: number;
  suggestions?: string[];
  /** @default "cipher-lst-active-histo" */
  projection?: "cipher-lst-active-histo";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseSchema: Schema<BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse> =
  s.object<BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse>(
    {
      data: s.optional(
        s.array(s.lazy(() => bioactivitySummaryAssayListNavigatorLstActiveHistoResponseSchema)),
      ),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("cipher-lst-active-histo"), "cipher-lst-active-histo"),
    },
    { additionalProperties: s.json() },
  );
