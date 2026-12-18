import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const ChemicalIdentifierProjection = {
  Full: "full",
  Header: "header",
  Synonyms: "synonyms",
} as const;
export type ChemicalIdentifierProjection =
  | (typeof ChemicalIdentifierProjection)[keyof typeof ChemicalIdentifierProjection]
  | (string & {});

export const chemicalIdentifierProjectionSchema: EnumSchema<ChemicalIdentifierProjection> =
  s.enumOf<ChemicalIdentifierProjection>(ChemicalIdentifierProjection);
