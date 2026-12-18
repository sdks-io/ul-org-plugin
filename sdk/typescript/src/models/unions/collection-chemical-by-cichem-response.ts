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
import {
  collectionChemicalNavigatorChmColsHistoResponseSchema,
  type CollectionChemicalNavigatorChmColsHistoResponse,
} from "../collection-chemical-navigator-chm-cols-histo-response.js";
import {
  collectionChemicalNavigatorChmColsResponseSchema,
  type CollectionChemicalNavigatorChmColsResponse,
} from "../collection-chemical-navigator-chm-cols-response.js";
import {
  collectionChemicalNavigatorExpColsHistoResponseSchema,
  type CollectionChemicalNavigatorExpColsHistoResponse,
} from "../collection-chemical-navigator-exp-cols-histo-response.js";
import {
  collectionChemicalNavigatorExpColsResponseSchema,
  type CollectionChemicalNavigatorExpColsResponse,
} from "../collection-chemical-navigator-exp-cols-response.js";
import {
  collectionChemicalNavigatorHzdColsHistoResponseSchema,
  type CollectionChemicalNavigatorHzdColsHistoResponse,
} from "../collection-chemical-navigator-hzd-cols-histo-response.js";
import {
  collectionChemicalNavigatorHzdColsResponseSchema,
  type CollectionChemicalNavigatorHzdColsResponse,
} from "../collection-chemical-navigator-hzd-cols-response.js";
import {
  collectionChemicalNavigatorTkColsHistoResponseSchema,
  type CollectionChemicalNavigatorTkColsHistoResponse,
} from "../collection-chemical-navigator-tk-cols-histo-response.js";
import {
  collectionChemicalNavigatorTkColsResponseSchema,
  type CollectionChemicalNavigatorTkColsResponse,
} from "../collection-chemical-navigator-tk-cols-response.js";

/** Collection-chemical row looked up by cichem id; the projection property selects the variant */
export type CollectionChemicalByCichemResponse =
  | (CollectionChemicalFullResponse & { projection: "full" })
  | (CollectionChemicalDetailsResponse & { projection: "chemicaldetails" })
  | (CollectionChemicalNavigatorChmColsResponse & { projection: "cipher-chm-cols" })
  | (CollectionChemicalNavigatorChmColsHistoResponse & { projection: "cipher-chm-cols-histo" })
  | (CollectionChemicalNavigatorExpColsResponse & { projection: "cipher-exp-cols" })
  | (CollectionChemicalNavigatorExpColsHistoResponse & { projection: "cipher-exp-cols-histo" })
  | (CollectionChemicalNavigatorHzdColsResponse & { projection: "cipher-hzd-cols" })
  | (CollectionChemicalNavigatorHzdColsHistoResponse & { projection: "cipher-hzd-cols-histo" })
  | (CollectionChemicalNavigatorTkColsResponse & { projection: "cipher-tk-cols" })
  | (CollectionChemicalNavigatorTkColsHistoResponse & { projection: "cipher-tk-cols-histo" });

export const collectionChemicalByCichemResponseSchema: Schema<CollectionChemicalByCichemResponse> =
  s.discriminatedUnion<CollectionChemicalByCichemResponse>("projection", {
    full: collectionChemicalFullResponseSchema,
    chemicaldetails: collectionChemicalDetailsResponseSchema,
    "cipher-chm-cols": collectionChemicalNavigatorChmColsResponseSchema,
    "cipher-chm-cols-histo": collectionChemicalNavigatorChmColsHistoResponseSchema,
    "cipher-exp-cols": collectionChemicalNavigatorExpColsResponseSchema,
    "cipher-exp-cols-histo": collectionChemicalNavigatorExpColsHistoResponseSchema,
    "cipher-hzd-cols": collectionChemicalNavigatorHzdColsResponseSchema,
    "cipher-hzd-cols-histo": collectionChemicalNavigatorHzdColsHistoResponseSchema,
    "cipher-tk-cols": collectionChemicalNavigatorTkColsResponseSchema,
    "cipher-tk-cols-histo": collectionChemicalNavigatorTkColsHistoResponseSchema,
  });
