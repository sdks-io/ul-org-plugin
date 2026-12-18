import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Summary of product category occurrence in CiExpo-Use */
export type ProductCategoryResponse = {
  /** Table primary key */
  id: number;
  /** Chemical Insights Chemical Identifier */
  cichemId: string;
  /** EPA DSSTox Substance Identifier */
  dtxsid: string;
  /** Product use category kind (e.g., formulation, article, occupation) */
  pucKind?: string | null;
  /** Product use category general category */
  generalCategory?: string | null;
  /** Product Use category product family */
  productFamily?: string | null;
  /** Product use category product type */
  productType?: string | null;
  /** Number of products */
  numProducts?: number | null;
  /** Number of Products Auto-assigned */
  numProdsAuto?: number | null;
  /** Short name for product use category */
  pucShort?: string | null;
  /** Combined name for product use category */
  pucCombined?: string | null;
  /** Date exported from database */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const productCategoryResponseSchema: Schema<ProductCategoryResponse> =
  s.object<ProductCategoryResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      dtxsid: s.string(),
      pucKind: s.optionalNullable(s.string()),
      generalCategory: s.optionalNullable(s.string()),
      productFamily: s.optionalNullable(s.string()),
      productType: s.optionalNullable(s.string()),
      numProducts: s.optionalNullable(s.int()),
      numProdsAuto: s.optionalNullable(s.int()),
      pucShort: s.optionalNullable(s.string()),
      pucCombined: s.optionalNullable(s.string()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
