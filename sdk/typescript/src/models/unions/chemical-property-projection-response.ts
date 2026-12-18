import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  chemicalPropertyCipherChemPropsResponseSchema,
  type ChemicalPropertyCipherChemPropsResponse,
} from "../chemical-property-cipher-chem-props-response.js";
import {
  chemicalPropertyDetailResponseSchema,
  type ChemicalPropertyDetailResponse,
} from "../chemical-property-detail-response.js";

/**
 * Chemical properties row; the projection property selects the variant. 'detail' is the default
 * raw-row variant returned when no projection is requested.
 */
export type ChemicalPropertyProjectionResponse =
  | (ChemicalPropertyDetailResponse & { projection: "detail" })
  | (ChemicalPropertyCipherChemPropsResponse & { projection: "cipher-chem-props" });

export const chemicalPropertyProjectionResponseSchema: Schema<ChemicalPropertyProjectionResponse> =
  s.discriminatedUnion<ChemicalPropertyProjectionResponse>("projection", {
    detail: chemicalPropertyDetailResponseSchema,
    "cipher-chem-props": chemicalPropertyCipherChemPropsResponseSchema,
  });
