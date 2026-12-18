import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Exposure navigator collection (cipher-exp-cols projection) from cichem_views.mv_collections with
 * its collection tags
 */
export type ChemicalCollectionNavigatorExpColsResponse = {
  /** Database primary key for the collection */
  id: number;
  /** Collection identifier stored in the collection_id column */
  collectionId?: number | null;
  /** Short name for collection */
  name?: string | null;
  /** Collection description */
  description?: string | null;
  /** Number of chemicals in collection */
  chemicalCount?: number | null;
  /**
   * Semicolon-separated names of the collection's domain tags (types), ordered by tag weight
   * descending then name; null if the collection has none
   */
  collectionTypes?: string | null;
  /** Date of last metadata update */
  updatedAt?: string | null;
  /** Collection display weight (higher weight = higher importance) */
  weight?: number | null;
  /** Date of last sync to source (either manual or programmatic) */
  lastSyncedAt?: Date | null;
  /** Collection reference URL */
  referenceUrl?: string | null;
  /** Date of export */
  exportDate: string;
  /** Version of the data */
  dataVersion: string;
  /** Projection discriminator identifying this response variant @default "cipher-exp-cols" */
  projection?: "cipher-exp-cols";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalCollectionNavigatorExpColsResponseSchema: Schema<ChemicalCollectionNavigatorExpColsResponse> =
  s.object<ChemicalCollectionNavigatorExpColsResponse>(
    {
      id: s.int(),
      collectionId: s.optionalNullable(s.int()),
      name: s.optionalNullable(s.string()),
      description: s.optionalNullable(s.string()),
      chemicalCount: s.optionalNullable(s.int()),
      collectionTypes: s.optionalNullable(s.string()),
      updatedAt: s.optionalNullable(s.dateOnly()),
      weight: s.optionalNullable(s.float64()),
      lastSyncedAt: s.optionalNullable(s.dateTime()),
      referenceUrl: s.optionalNullable(s.string()),
      exportDate: s.dateOnly(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("cipher-exp-cols"), "cipher-exp-cols"),
    },
    { additionalProperties: s.json() },
  );
