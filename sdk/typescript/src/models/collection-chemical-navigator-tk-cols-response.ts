import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Collection containing the chemical, for the toxicokinetics navigator (cipher-tk-cols projection)
 */
export type CollectionChemicalNavigatorTkColsResponse = {
  /** Database ID for collection */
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
  /** Collection reference URL */
  referenceUrl?: string | null;
  /** Date of last sync to source (either manual or programmatic) */
  lastSyncedAt?: Date | null;
  /** Collection display weight (higher weight = higher importance) */
  weight?: number | null;
  /** Date of export */
  exportDate: string;
  /** Version of the data */
  dataVersion: string;
  /** Projection discriminator identifying this response variant @default "cipher-tk-cols" */
  projection?: "cipher-tk-cols";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const collectionChemicalNavigatorTkColsResponseSchema: Schema<CollectionChemicalNavigatorTkColsResponse> =
  s.object<CollectionChemicalNavigatorTkColsResponse>(
    {
      collectionId: s.optionalNullable(s.int()),
      name: s.optionalNullable(s.string()),
      description: s.optionalNullable(s.string()),
      chemicalCount: s.optionalNullable(s.int()),
      collectionTypes: s.optionalNullable(s.string()),
      updatedAt: s.optionalNullable(s.dateOnly()),
      referenceUrl: s.optionalNullable(s.string()),
      lastSyncedAt: s.optionalNullable(s.dateTime()),
      weight: s.optionalNullable(s.float64()),
      exportDate: s.dateOnly(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("cipher-tk-cols"), "cipher-tk-cols"),
    },
    { additionalProperties: s.json() },
  );
