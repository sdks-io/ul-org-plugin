import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Chemical collections data from CIIW Chemistry (cichem_views.mv_collections) */
export type ChemicalCollectionCatalogFullResponse = {
  /** Database primary key for the collection */
  id: number;
  /** Short name for collection */
  name?: string | null;
  /** Collection description */
  description?: string | null;
  /** Number of chemicals in collection */
  chemicalCount?: number | null;
  /** Date of export */
  exportDate: string;
  /** Version of the data */
  dataVersion: string;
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
  /** Were chemicals assigned to this collection programmatically? */
  isGenerated?: boolean | null;
  /** Date of last sync to source (either manual or programmatic) */
  lastSyncedAt?: Date | null;
  /** Display collection in the chemistry module of the CIPHER app */
  displayCipherChemistry?: boolean | null;
  /** Display collection in the exposure module of the CIPHER app */
  displayCipherExposure?: boolean | null;
  /** Display collection in the hazard module of the CIPHER app */
  displayCipherHazard?: boolean | null;
  /** Display collection in the toxicokinetics module of the CIPHER app */
  displayCipherTk?: boolean | null;
  /** Projection discriminator identifying this response variant @default "full" */
  projection?: "full";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalCollectionCatalogFullResponseSchema: Schema<ChemicalCollectionCatalogFullResponse> =
  s.object<ChemicalCollectionCatalogFullResponse>(
    {
      id: s.int(),
      name: s.optionalNullable(s.string()),
      description: s.optionalNullable(s.string()),
      chemicalCount: s.optionalNullable(s.int()),
      exportDate: s.dateOnly(),
      dataVersion: s.string(),
      referenceUrl: s.optionalNullable(s.string()),
      updatedAt: s.optionalNullable(s.dateOnly()),
      createdAt: s.optionalNullable(s.dateOnly()),
      weight: s.optionalNullable(s.float64()),
      collectionId: s.optionalNullable(s.int()),
      isGenerated: s.optionalNullable(s.boolean()),
      lastSyncedAt: s.optionalNullable(s.dateTime()),
      displayCipherChemistry: s.optionalNullable(s.boolean()),
      displayCipherExposure: s.optionalNullable(s.boolean()),
      displayCipherHazard: s.optionalNullable(s.boolean()),
      displayCipherTk: s.optionalNullable(s.boolean()),
      projection: s.defaulted(s.literal("full"), "full"),
    },
    { additionalProperties: s.json() },
  );
