import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseSchema,
  type BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse,
} from "../bioactivity-summary-assay-list-navigator-lst-active-histo-search-response.js";
import {
  bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseSchema,
  type BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse,
} from "../bioactivity-summary-assay-list-navigator-lst-cov-histo-search-response.js";
import {
  bioactivitySummaryAssayListSearchResponseSchema,
  type BioactivitySummaryAssayListSearchResponse,
} from "../bioactivity-summary-assay-list-search-response.js";

/**
 * Response for the bioactivity summary by assay list endpoint; the projection property selects the
 * variant.
 */
export type BioactivitySummaryAssayListProjectionResponse =
  | (BioactivitySummaryAssayListSearchResponse & { projection: "detail" })
  | (BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse & { projection: "cipher-lst-cov-histo" })
  | (BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse & {
      projection: "cipher-lst-active-histo";
    });

export const bioactivitySummaryAssayListProjectionResponseSchema: Schema<BioactivitySummaryAssayListProjectionResponse> =
  s.discriminatedUnion<BioactivitySummaryAssayListProjectionResponse>("projection", {
    detail: bioactivitySummaryAssayListSearchResponseSchema,
    "cipher-lst-cov-histo": bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseSchema,
    "cipher-lst-active-histo": bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseSchema,
  });
