import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  bioactivityNavigatorPotencyDetailsSearchResponseSchema,
  type BioactivityNavigatorPotencyDetailsSearchResponse,
} from "../bioactivity-navigator-potency-details-search-response.js";
import {
  bioactivitySearchResponseSchema,
  type BioactivitySearchResponse,
} from "../bioactivity-search-response.js";

/** Response for the bioactivity endpoint; the projection property selects the variant. */
export type BioactivityProjectionResponse =
  | (BioactivitySearchResponse & { projection: "detail" })
  | (BioactivityNavigatorPotencyDetailsSearchResponse & { projection: "cipher-potency-details" });

export const bioactivityProjectionResponseSchema: Schema<BioactivityProjectionResponse> =
  s.discriminatedUnion<BioactivityProjectionResponse>("projection", {
    detail: bioactivitySearchResponseSchema,
    "cipher-potency-details": bioactivityNavigatorPotencyDetailsSearchResponseSchema,
  });
