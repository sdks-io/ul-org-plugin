import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  collectionChemicalDetailsResponseSchema,
  type CollectionChemicalDetailsResponse,
} from "../collection-chemical-details-response.js";
import {
  collectionChemicalFullResponseSchema,
  type CollectionChemicalFullResponse,
} from "../collection-chemical-full-response.js";

/**
 * Collection-chemical row looked up by collection id; the projection property selects the variant
 */
export type CollectionChemicalByCollectionResponse =
  | (CollectionChemicalFullResponse & { projection: "full" })
  | (CollectionChemicalDetailsResponse & { projection: "chemicaldetails" });

export const collectionChemicalByCollectionResponseSchema: Schema<CollectionChemicalByCollectionResponse> =
  s.discriminatedUnion<CollectionChemicalByCollectionResponse>("projection", {
    full: collectionChemicalFullResponseSchema,
    chemicaldetails: collectionChemicalDetailsResponseSchema,
  });
