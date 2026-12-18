import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const CollectionChemicalByCollectionProjection = {
  Full: "full",
  Chemicaldetails: "chemicaldetails",
} as const;
export type CollectionChemicalByCollectionProjection =
  | (typeof CollectionChemicalByCollectionProjection)[keyof typeof CollectionChemicalByCollectionProjection]
  | (string & {});

export const collectionChemicalByCollectionProjectionSchema: EnumSchema<CollectionChemicalByCollectionProjection> =
  s.enumOf<CollectionChemicalByCollectionProjection>(CollectionChemicalByCollectionProjection);
