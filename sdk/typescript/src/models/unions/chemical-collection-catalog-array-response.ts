import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  chemicalCollectionCatalogFullResponseSchema,
  type ChemicalCollectionCatalogFullResponse,
} from "../chemical-collection-catalog-full-response.js";
import {
  chemicalCollectionCatalogStandardResponseSchema,
  type ChemicalCollectionCatalogStandardResponse,
} from "../chemical-collection-catalog-standard-response.js";
import {
  chemicalCollectionNavigatorChmColsHistoResponseSchema,
  type ChemicalCollectionNavigatorChmColsHistoResponse,
} from "../chemical-collection-navigator-chm-cols-histo-response.js";
import {
  chemicalCollectionNavigatorChmColsResponseSchema,
  type ChemicalCollectionNavigatorChmColsResponse,
} from "../chemical-collection-navigator-chm-cols-response.js";
import {
  chemicalCollectionNavigatorExpColsHistoResponseSchema,
  type ChemicalCollectionNavigatorExpColsHistoResponse,
} from "../chemical-collection-navigator-exp-cols-histo-response.js";
import {
  chemicalCollectionNavigatorExpColsResponseSchema,
  type ChemicalCollectionNavigatorExpColsResponse,
} from "../chemical-collection-navigator-exp-cols-response.js";
import {
  chemicalCollectionNavigatorExpThmbResponseSchema,
  type ChemicalCollectionNavigatorExpThmbResponse,
} from "../chemical-collection-navigator-exp-thmb-response.js";
import {
  chemicalCollectionNavigatorHzdColsHistoResponseSchema,
  type ChemicalCollectionNavigatorHzdColsHistoResponse,
} from "../chemical-collection-navigator-hzd-cols-histo-response.js";
import {
  chemicalCollectionNavigatorHzdColsResponseSchema,
  type ChemicalCollectionNavigatorHzdColsResponse,
} from "../chemical-collection-navigator-hzd-cols-response.js";
import {
  chemicalCollectionNavigatorHzdThmbResponseSchema,
  type ChemicalCollectionNavigatorHzdThmbResponse,
} from "../chemical-collection-navigator-hzd-thmb-response.js";
import {
  chemicalCollectionNavigatorTkColsHistoResponseSchema,
  type ChemicalCollectionNavigatorTkColsHistoResponse,
} from "../chemical-collection-navigator-tk-cols-histo-response.js";
import {
  chemicalCollectionNavigatorTkColsResponseSchema,
  type ChemicalCollectionNavigatorTkColsResponse,
} from "../chemical-collection-navigator-tk-cols-response.js";
import {
  chemicalCollectionNavigatorTkThmbResponseSchema,
  type ChemicalCollectionNavigatorTkThmbResponse,
} from "../chemical-collection-navigator-tk-thmb-response.js";

export type ChemicalCollectionCatalogArrayResponse =
  | (ChemicalCollectionCatalogStandardResponse & { projection: "standard" })
  | (ChemicalCollectionCatalogFullResponse & { projection: "full" })
  | (ChemicalCollectionNavigatorChmColsHistoResponse & { projection: "cipher-chm-cols-histo" })
  | (ChemicalCollectionNavigatorChmColsResponse & { projection: "cipher-chm-cols" })
  | (ChemicalCollectionNavigatorExpColsResponse & { projection: "cipher-exp-cols" })
  | (ChemicalCollectionNavigatorExpColsHistoResponse & { projection: "cipher-exp-cols-histo" })
  | (ChemicalCollectionNavigatorExpThmbResponse & { projection: "cipher-exp-thmb" })
  | (ChemicalCollectionNavigatorHzdColsHistoResponse & { projection: "cipher-hzd-cols-histo" })
  | (ChemicalCollectionNavigatorHzdColsResponse & { projection: "cipher-hzd-cols" })
  | (ChemicalCollectionNavigatorHzdThmbResponse & { projection: "cipher-hzd-thmb" })
  | (ChemicalCollectionNavigatorTkColsHistoResponse & { projection: "cipher-tk-cols-histo" })
  | (ChemicalCollectionNavigatorTkColsResponse & { projection: "cipher-tk-cols" })
  | (ChemicalCollectionNavigatorTkThmbResponse & { projection: "cipher-tk-thmb" });

export const chemicalCollectionCatalogArrayResponseSchema: Schema<ChemicalCollectionCatalogArrayResponse> =
  s.discriminatedUnion<ChemicalCollectionCatalogArrayResponse>("projection", {
    standard: chemicalCollectionCatalogStandardResponseSchema,
    full: chemicalCollectionCatalogFullResponseSchema,
    "cipher-chm-cols-histo": chemicalCollectionNavigatorChmColsHistoResponseSchema,
    "cipher-chm-cols": chemicalCollectionNavigatorChmColsResponseSchema,
    "cipher-exp-cols": chemicalCollectionNavigatorExpColsResponseSchema,
    "cipher-exp-cols-histo": chemicalCollectionNavigatorExpColsHistoResponseSchema,
    "cipher-exp-thmb": chemicalCollectionNavigatorExpThmbResponseSchema,
    "cipher-hzd-cols-histo": chemicalCollectionNavigatorHzdColsHistoResponseSchema,
    "cipher-hzd-cols": chemicalCollectionNavigatorHzdColsResponseSchema,
    "cipher-hzd-thmb": chemicalCollectionNavigatorHzdThmbResponseSchema,
    "cipher-tk-cols-histo": chemicalCollectionNavigatorTkColsHistoResponseSchema,
    "cipher-tk-cols": chemicalCollectionNavigatorTkColsResponseSchema,
    "cipher-tk-thmb": chemicalCollectionNavigatorTkThmbResponseSchema,
  });
