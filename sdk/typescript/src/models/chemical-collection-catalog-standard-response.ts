import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Chemical collections data from CIIW Chemistry (cichem_views.mv_collections) */
export type ChemicalCollectionCatalogStandardResponse = {
  /** Database primary key for the collection */
  id: number;
  /** Short name for collection */
  name?: string | null;
  /** Collection description */
  description?: string | null;
  /** Number of chemicals in collection */
  chemicalCount?: number | null;
  /** Collection reference URL */
  referenceUrl?: string | null;
  /** Date of last metadata update */
  updatedAt?: string | null;
  /** Date of creation */
  createdAt?: string | null;
  /** Collection display weight (higher weight = higher importance) */
  weight?: number | null;
  /** Collection identifier stored in the collection_id column */
  collectionId?: number | null;
  /** Projection discriminator identifying this response variant @default "standard" */
  projection?: "standard";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalCollectionCatalogStandardResponseSchema: Schema<ChemicalCollectionCatalogStandardResponse> =
  s.object<ChemicalCollectionCatalogStandardResponse>(
    {
      id: s.int(),
      name: s.optionalNullable(s.string()),
      description: s.optionalNullable(s.string()),
      chemicalCount: s.optionalNullable(s.int()),
      referenceUrl: s.optionalNullable(s.string()),
      updatedAt: s.optionalNullable(s.dateOnly()),
      createdAt: s.optionalNullable(s.dateOnly()),
      weight: s.optionalNullable(s.float64()),
      collectionId: s.optionalNullable(s.int()),
      projection: s.defaulted(s.literal("standard"), "standard"),
    },
    { additionalProperties: s.json() },
  );
