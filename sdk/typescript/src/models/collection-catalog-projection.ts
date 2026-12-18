import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const CollectionCatalogProjection = {
  Standard: "standard",
  Full: "full",
  CipherChmColsHisto: "cipher-chm-cols-histo",
  CipherChmCols: "cipher-chm-cols",
  CipherExpCols: "cipher-exp-cols",
  CipherExpColsHisto: "cipher-exp-cols-histo",
  CipherExpThmb: "cipher-exp-thmb",
  CipherHzdColsHisto: "cipher-hzd-cols-histo",
  CipherHzdCols: "cipher-hzd-cols",
  CipherHzdThmb: "cipher-hzd-thmb",
  CipherTkColsHisto: "cipher-tk-cols-histo",
  CipherTkCols: "cipher-tk-cols",
  CipherTkThmb: "cipher-tk-thmb",
} as const;
export type CollectionCatalogProjection =
  | (typeof CollectionCatalogProjection)[keyof typeof CollectionCatalogProjection]
  | (string & {});

export const collectionCatalogProjectionSchema: EnumSchema<CollectionCatalogProjection> =
  s.enumOf<CollectionCatalogProjection>(CollectionCatalogProjection);
