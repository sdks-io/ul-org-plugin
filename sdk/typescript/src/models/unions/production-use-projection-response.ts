import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  navigatorEmissionSummaryResponseSchema,
  type NavigatorEmissionSummaryResponse,
} from "../navigator-emission-summary-response.js";
import {
  navigatorProdVolResponseSchema,
  type NavigatorProdVolResponse,
} from "../navigator-prod-vol-response.js";
import {
  productionUseDetailResponseSchema,
  type ProductionUseDetailResponse,
} from "../production-use-detail-response.js";

/** Production use row for search by chemical ID; the projection property selects the variant. */
export type ProductionUseProjectionResponse =
  | (ProductionUseDetailResponse & { projection: "detail" })
  | (NavigatorEmissionSummaryResponse & { projection: "cipher-emission-summary" })
  | (NavigatorProdVolResponse & { projection: "cipher-prod-vol" });

export const productionUseProjectionResponseSchema: Schema<ProductionUseProjectionResponse> =
  s.discriminatedUnion<ProductionUseProjectionResponse>("projection", {
    detail: productionUseDetailResponseSchema,
    "cipher-emission-summary": navigatorEmissionSummaryResponseSchema,
    "cipher-prod-vol": navigatorProdVolResponseSchema,
  });
