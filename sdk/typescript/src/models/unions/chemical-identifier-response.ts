import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  chemicalIdentifierFullResponseSchema,
  type ChemicalIdentifierFullResponse,
} from "../chemical-identifier-full-response.js";
import {
  chemicalIdentifierHeaderResponseSchema,
  type ChemicalIdentifierHeaderResponse,
} from "../chemical-identifier-header-response.js";
import {
  chemicalIdentifierSynonymsResponseSchema,
  type ChemicalIdentifierSynonymsResponse,
} from "../chemical-identifier-synonyms-response.js";

/** Chemical identifier row; the projection property selects the variant */
export type ChemicalIdentifierResponse =
  | (ChemicalIdentifierFullResponse & { projection: "full" })
  | (ChemicalIdentifierHeaderResponse & { projection: "header" })
  | (ChemicalIdentifierSynonymsResponse & { projection: "synonyms" });

export const chemicalIdentifierResponseSchema: Schema<ChemicalIdentifierResponse> =
  s.discriminatedUnion<ChemicalIdentifierResponse>("projection", {
    full: chemicalIdentifierFullResponseSchema,
    header: chemicalIdentifierHeaderResponseSchema,
    synonyms: chemicalIdentifierSynonymsResponseSchema,
  });
