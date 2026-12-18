import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Collection-chemical link from cichem_views.mv_collection_chemicals enriched with chemical details
 * (chemicaldetails projection). Junction table for collection-chemical relationships from CIIW
 * Chemistry
 */
export type CollectionChemicalDetailsResponse = {
  /** Data Platform surrogate key */
  id: number;
  /** Database ID for collection (FK to mv_collections.id) */
  collectionId?: number | null;
  /** Database ID for chemical (FK to mv_chemical_compounds.id) */
  chemicalId?: number | null;
  /** Date of export */
  exportDate: string;
  /** Version of the data */
  dataVersion: string;
  /** Database ID for chemical (internal), from the chemical details */
  chemicalIdentifierId?: number | null;
  /** Primary name of the chemical */
  chemicalPrimaryName?: string | null;
  /** CAS Registry Number of the chemical */
  chemicalCasrn?: string | null;
  /** Formatted checksum string ID for chemical */
  cichemId: string;
  /** Projection discriminator identifying this response variant @default "chemicaldetails" */
  projection?: "chemicaldetails";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const collectionChemicalDetailsResponseSchema: Schema<CollectionChemicalDetailsResponse> =
  s.object<CollectionChemicalDetailsResponse>(
    {
      id: s.int(),
      collectionId: s.optionalNullable(s.int()),
      chemicalId: s.optionalNullable(s.int()),
      exportDate: s.dateOnly(),
      dataVersion: s.string(),
      chemicalIdentifierId: s.optionalNullable(s.int()),
      chemicalPrimaryName: s.optionalNullable(s.string()),
      chemicalCasrn: s.optionalNullable(s.string()),
      cichemId: s.string(),
      projection: s.defaulted(s.literal("chemicaldetails"), "chemicaldetails"),
    },
    { additionalProperties: s.json() },
  );
