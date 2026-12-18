import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  toxcastErPathwayModelDetailResponseSchema,
  type ToxcastErPathwayModelDetailResponse,
} from "../toxcast-er-pathway-model-detail-response.js";
import {
  toxcastErPathwayModelNavigatorResponseSchema,
  type ToxcastErPathwayModelNavigatorResponse,
} from "../toxcast-er-pathway-model-navigator-response.js";

/**
 * ToxcastErPathwayModel row returned by the by-cichem-id endpoints; the projection property selects
 * the variant.
 */
export type ToxcastErPathwayModelProjectionResponse =
  | (ToxcastErPathwayModelDetailResponse & { projection: "detail" })
  | (ToxcastErPathwayModelNavigatorResponse & { projection: "cipher-toxcast-er" });

export const toxcastErPathwayModelProjectionResponseSchema: Schema<ToxcastErPathwayModelProjectionResponse> =
  s.discriminatedUnion<ToxcastErPathwayModelProjectionResponse>("projection", {
    detail: toxcastErPathwayModelDetailResponseSchema,
    "cipher-toxcast-er": toxcastErPathwayModelNavigatorResponseSchema,
  });
