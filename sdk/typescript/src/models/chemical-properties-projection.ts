import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const ChemicalPropertiesProjection = {
  CipherChemProps: "cipher-chem-props",
} as const;
export type ChemicalPropertiesProjection =
  | (typeof ChemicalPropertiesProjection)[keyof typeof ChemicalPropertiesProjection]
  | (string & {});

export const chemicalPropertiesProjectionSchema: EnumSchema<ChemicalPropertiesProjection> =
  s.enumOf<ChemicalPropertiesProjection>(ChemicalPropertiesProjection);
