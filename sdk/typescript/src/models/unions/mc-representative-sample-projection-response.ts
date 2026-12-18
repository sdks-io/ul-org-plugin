import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseSchema,
  type McRepresentativeSampleNavigatorMbcDistHistoSearchResponse,
} from "../mc-representative-sample-navigator-mbc-dist-histo-search-response.js";
import {
  mcRepresentativeSampleSearchResponseSchema,
  type McRepresentativeSampleSearchResponse,
} from "../mc-representative-sample-search-response.js";

/**
 * Response for the mc representative sample endpoint; the projection property selects the variant.
 */
export type McRepresentativeSampleProjectionResponse =
  | (McRepresentativeSampleSearchResponse & { projection: "detail" })
  | (McRepresentativeSampleNavigatorMbcDistHistoSearchResponse & { projection: "cipher-mbc-dist-histo" });

export const mcRepresentativeSampleProjectionResponseSchema: Schema<McRepresentativeSampleProjectionResponse> =
  s.discriminatedUnion<McRepresentativeSampleProjectionResponse>("projection", {
    detail: mcRepresentativeSampleSearchResponseSchema,
    "cipher-mbc-dist-histo": mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseSchema,
  });
