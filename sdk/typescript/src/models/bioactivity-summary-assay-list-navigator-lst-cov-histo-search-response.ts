import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivitySummaryAssayListNavigatorLstCovHistoResponseSchema,
  type BioactivitySummaryAssayListNavigatorLstCovHistoResponse,
} from "./bioactivity-summary-assay-list-navigator-lst-cov-histo-response.js";

/**
 * Search response wrapper for the cipher-lst-cov-histo projection of bioactivity summary by assay
 * list
 */
export type BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse = {
  data?: BioactivitySummaryAssayListNavigatorLstCovHistoResponse[];
  total?: number;
  suggestions?: string[];
  /** @default "cipher-lst-cov-histo" */
  projection?: "cipher-lst-cov-histo";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseSchema: Schema<BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse> =
  s.object<BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => bioactivitySummaryAssayListNavigatorLstCovHistoResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("cipher-lst-cov-histo"), "cipher-lst-cov-histo"),
    },
    { additionalProperties: s.json() },
  );
