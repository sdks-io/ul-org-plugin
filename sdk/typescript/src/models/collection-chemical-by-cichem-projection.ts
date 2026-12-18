import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const CollectionChemicalByCichemProjection = {
  Full: "full",
  Chemicaldetails: "chemicaldetails",
  CipherChmCols: "cipher-chm-cols",
  CipherChmColsHisto: "cipher-chm-cols-histo",
  CipherExpCols: "cipher-exp-cols",
  CipherExpColsHisto: "cipher-exp-cols-histo",
  CipherHzdCols: "cipher-hzd-cols",
  CipherHzdColsHisto: "cipher-hzd-cols-histo",
  CipherTkCols: "cipher-tk-cols",
  CipherTkColsHisto: "cipher-tk-cols-histo",
} as const;
export type CollectionChemicalByCichemProjection =
  | (typeof CollectionChemicalByCichemProjection)[keyof typeof CollectionChemicalByCichemProjection]
  | (string & {});

export const collectionChemicalByCichemProjectionSchema: EnumSchema<CollectionChemicalByCichemProjection> =
  s.enumOf<CollectionChemicalByCichemProjection>(CollectionChemicalByCichemProjection);
