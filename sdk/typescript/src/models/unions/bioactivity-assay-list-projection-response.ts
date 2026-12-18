import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  bioactivityAssayListNavigatorPotencyAssayListSearchResponseSchema,
  type BioactivityAssayListNavigatorPotencyAssayListSearchResponse,
} from "../bioactivity-assay-list-navigator-potency-assay-list-search-response.js";
import {
  bioactivityAssayListNavigatorPotencyTissueSearchResponseSchema,
  type BioactivityAssayListNavigatorPotencyTissueSearchResponse,
} from "../bioactivity-assay-list-navigator-potency-tissue-search-response.js";
import {
  bioactivityAssayListSearchResponseSchema,
  type BioactivityAssayListSearchResponse,
} from "../bioactivity-assay-list-search-response.js";

/**
 * Response for the bioactivity by assay list endpoint; the projection property selects the variant.
 */
export type BioactivityAssayListProjectionResponse =
  | (BioactivityAssayListSearchResponse & { projection: "detail" })
  | (BioactivityAssayListNavigatorPotencyAssayListSearchResponse & {
      projection: "cipher-potency-assay-list";
    })
  | (BioactivityAssayListNavigatorPotencyTissueSearchResponse & { projection: "cipher-potency-tissue" });

export const bioactivityAssayListProjectionResponseSchema: Schema<BioactivityAssayListProjectionResponse> =
  s.discriminatedUnion<BioactivityAssayListProjectionResponse>("projection", {
    detail: bioactivityAssayListSearchResponseSchema,
    "cipher-potency-assay-list": bioactivityAssayListNavigatorPotencyAssayListSearchResponseSchema,
    "cipher-potency-tissue": bioactivityAssayListNavigatorPotencyTissueSearchResponseSchema,
  });
