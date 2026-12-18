import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Extended chemical identifier data from CIIW chemistry (cichem_views.mv_chemical_identifiers) */
export type ChemicalIdentifierFullResponse = {
  /** Data Platform surrogate key */
  id: number;
  /** Database ID for chemical (internal, FK to mv_chemical_compounds.id) */
  chemicalId?: number | null;
  /** Name of identifier type (e.g., DTXSID, DTXCID, PubChem CID) */
  typeName?: string | null;
  /** Description of identifier type */
  typeDescription?: string | null;
  /** Sort order of identifier type (ascending, lower first) */
  typeSortOrder?: number | null;
  /** Display value in header links */
  displayInHeaderLinks?: boolean | null;
  /** Display value in synonyms list */
  displayInSynonymsList?: boolean | null;
  /** Display value as an individual entry in the identifiers widget */
  displayAsIndividual?: boolean | null;
  /** Chemical identifier value */
  value?: string | null;
  /** The substituted URL for this identifier */
  url?: string | null;
  /** Date of export */
  exportDate: string;
  /** Version of the data */
  dataVersion: string;
  /** Projection discriminator identifying this response variant @default "full" */
  projection?: "full";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalIdentifierFullResponseSchema: Schema<ChemicalIdentifierFullResponse> =
  s.object<ChemicalIdentifierFullResponse>(
    {
      id: s.int(),
      chemicalId: s.optionalNullable(s.int()),
      typeName: s.optionalNullable(s.string()),
      typeDescription: s.optionalNullable(s.string()),
      typeSortOrder: s.optionalNullable(s.int()),
      displayInHeaderLinks: s.optionalNullable(s.boolean()),
      displayInSynonymsList: s.optionalNullable(s.boolean()),
      displayAsIndividual: s.optionalNullable(s.boolean()),
      value: s.optionalNullable(s.string()),
      url: s.optionalNullable(s.string()),
      exportDate: s.dateOnly(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("full"), "full"),
    },
    { additionalProperties: s.json() },
  );
