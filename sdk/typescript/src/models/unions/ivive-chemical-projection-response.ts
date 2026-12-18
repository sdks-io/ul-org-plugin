import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  iviveChemicalDetailResponseSchema,
  type IviveChemicalDetailResponse,
} from "../ivive-chemical-detail-response.js";
import {
  iviveChemicalNavigatorResponseSchema,
  type IviveChemicalNavigatorResponse,
} from "../ivive-chemical-navigator-response.js";

/** IVIVE chemicals row for search by CiChem ID; the projection property selects the variant. */
export type IviveChemicalProjectionResponse =
  | (IviveChemicalDetailResponse & { projection: "detail" })
  | (IviveChemicalNavigatorResponse & { projection: "cipher-ivive-chemicals" });

export const iviveChemicalProjectionResponseSchema: Schema<IviveChemicalProjectionResponse> =
  s.discriminatedUnion<IviveChemicalProjectionResponse>("projection", {
    detail: iviveChemicalDetailResponseSchema,
    "cipher-ivive-chemicals": iviveChemicalNavigatorResponseSchema,
  });
