import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Collection-type histogram bucket for the chemistry navigator (cipher-chm-cols-histo projection):
 * number of the chemical's collections per collection tag (type)
 */
export type CollectionChemicalNavigatorChmColsHistoResponse = {
  /** Name of tag (collection type); Unspecified groups collections with no domain tag */
  collectionType?: string;
  /** Description of tag */
  collectionTypeDescription?: string;
  /**
   * Weight of the collection tag (higher weight = higher importance); -1 for the Unspecified bucket
   */
  weight?: number;
  /** Number of collections with this tag */
  collectionCount?: number;
  /** Projection discriminator identifying this response variant @default "cipher-chm-cols-histo" */
  projection?: "cipher-chm-cols-histo";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const collectionChemicalNavigatorChmColsHistoResponseSchema: Schema<CollectionChemicalNavigatorChmColsHistoResponse> =
  s.object<CollectionChemicalNavigatorChmColsHistoResponse>(
    {
      collectionType: s.optional(s.string()),
      collectionTypeDescription: s.optional(s.string()),
      weight: s.optional(s.float64()),
      collectionCount: s.optional(s.int()),
      projection: s.defaulted(s.literal("cipher-chm-cols-histo"), "cipher-chm-cols-histo"),
    },
    { additionalProperties: s.json() },
  );
