import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Collection-chemical link from cichem_views.mv_collection_chemicals (full projection). Junction
 * table for collection-chemical relationships from CIIW Chemistry
 */
export type CollectionChemicalFullResponse = {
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
  /** Projection discriminator identifying this response variant @default "full" */
  projection?: "full";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const collectionChemicalFullResponseSchema: Schema<CollectionChemicalFullResponse> =
  s.object<CollectionChemicalFullResponse>(
    {
      id: s.int(),
      collectionId: s.optionalNullable(s.int()),
      chemicalId: s.optionalNullable(s.int()),
      exportDate: s.dateOnly(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("full"), "full"),
    },
    { additionalProperties: s.json() },
  );
