import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Collection groups to combine using union within each group and intersection across groups */
export type CollectionChemicalIntegrateRequest = {
  /**
   * Up to three collection groups, with at most five collection_id values per group. Empty groups
   * are ignored.
   */
  collections?: number[][];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const collectionChemicalIntegrateRequestSchema: Schema<CollectionChemicalIntegrateRequest> =
  s.object<CollectionChemicalIntegrateRequest>(
    {
      collections: s.optional(s.array(s.array(s.int()))),
    },
    { additionalProperties: s.json() },
  );
