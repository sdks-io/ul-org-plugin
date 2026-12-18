import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  toxcastArPathwayModelDetailResponseSchema,
  type ToxcastArPathwayModelDetailResponse,
} from "../toxcast-ar-pathway-model-detail-response.js";
import {
  toxcastArPathwayModelNavigatorResponseSchema,
  type ToxcastArPathwayModelNavigatorResponse,
} from "../toxcast-ar-pathway-model-navigator-response.js";

/**
 * ToxcastArPathwayModel row returned by the by-cichem-id endpoints; the projection property selects
 * the variant.
 */
export type ToxcastArPathwayModelProjectionResponse =
  | (ToxcastArPathwayModelDetailResponse & { projection: "detail" })
  | (ToxcastArPathwayModelNavigatorResponse & { projection: "cipher-toxcast-ar" });

export const toxcastArPathwayModelProjectionResponseSchema: Schema<ToxcastArPathwayModelProjectionResponse> =
  s.discriminatedUnion<ToxcastArPathwayModelProjectionResponse>("projection", {
    detail: toxcastArPathwayModelDetailResponseSchema,
    "cipher-toxcast-ar": toxcastArPathwayModelNavigatorResponseSchema,
  });
