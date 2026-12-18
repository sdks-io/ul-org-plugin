import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const EmissionProjection = {
  Detail: "detail",
  CipherEmissionSummary: "cipher-emission-summary",
  CipherEmissionSummary2: "CIPHER_EMISSION_SUMMARY",
} as const;
export type EmissionProjection = (typeof EmissionProjection)[keyof typeof EmissionProjection] | (string & {});

export const emissionProjectionSchema: EnumSchema<EmissionProjection> =
  s.enumOf<EmissionProjection>(EmissionProjection);
