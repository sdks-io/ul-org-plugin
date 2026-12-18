import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  chemicalCollectionListResponseInternalSchema,
  chemicalCollectionListResponseSchema,
  type ChemicalCollectionListResponse,
} from "../chemical-collection-list-response.js";
import {
  chemicalCollectionCatalogArrayResponseSchema,
  type ChemicalCollectionCatalogArrayResponse,
} from "./chemical-collection-catalog-array-response.js";

export type ChemicalCollectionsResponse =
  | ChemicalCollectionListResponse
  | ChemicalCollectionCatalogArrayResponse[];

export const chemicalCollectionsResponseInternalSchema: Schema<ChemicalCollectionsResponse> =
  s.of<ChemicalCollectionsResponse>(
    s.union([
      s.lazy(() => chemicalCollectionListResponseInternalSchema),
      s.array(s.lazy(() => chemicalCollectionCatalogArrayResponseSchema)),
    ]),
  );

export const chemicalCollectionsResponseSchema: Schema<ChemicalCollectionsResponse> = s.lazySchema(() =>
  s.of<ChemicalCollectionsResponse>(
    s.union([
      s.lazy(() => chemicalCollectionListResponseSchema),
      s.array(s.lazy(() => chemicalCollectionCatalogArrayResponseSchema)),
    ]),
  ),
);
