import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const ProductionUseProjection = {
  Detail: "detail",
  CipherEmissionSummary: "cipher-emission-summary",
  CipherProdVol: "cipher-prod-vol",
  CipherEmissionSummary2: "CIPHER_EMISSION_SUMMARY",
  CipherProdVol2: "CIPHER_PROD_VOL",
} as const;
export type ProductionUseProjection =
  | (typeof ProductionUseProjection)[keyof typeof ProductionUseProjection]
  | (string & {});

export const productionUseProjectionSchema: EnumSchema<ProductionUseProjection> =
  s.enumOf<ProductionUseProjection>(ProductionUseProjection);
