import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Composition of consumer products in CiExpo-Use */
export type ProductCompositionResponse = {
  /** Table primary key */
  id: number;
  /** Chemical Insights Registry of Chemicals Identifier */
  cichemId: string;
  /** Product name as reported in source document */
  productName?: string | null;
  /** Cleaned minimum weight fraction of chemical in product, where available */
  cleanMinWf?: number | null;
  /** Cleaned central weight fraction of chemical in product, where available */
  cleanCentralWf?: number | null;
  /** Cleaned maximum weight fraction of chemical in product, where available */
  cleanMaxWf?: number | null;
  /** Product use category kind (e.g., formulation, article, occupation) */
  pucKind?: string | null;
  /** Product use category general category */
  generalCategory?: string | null;
  /** Product Use category product family */
  productFamily?: string | null;
  /** Product use category product type */
  productType?: string | null;
  /** Universal Product Code associated with product, where available */
  upc?: string | null;
  /** Product component */
  component?: string | null;
  /** Chemical function category, either OECD harmonized category or custom harmonized category */
  functionCategory?: string | null;
  /** Date exported from database */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** Product use category classification method */
  pucClassificationMethod?: string | null;
  /** Short name for product use category */
  pucShort?: string | null;
  /** Combined name for product use category */
  pucCombined?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const productCompositionResponseSchema: Schema<ProductCompositionResponse> =
  s.object<ProductCompositionResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      productName: s.optionalNullable(s.string()),
      cleanMinWf: s.optionalNullable(s.float64()),
      cleanCentralWf: s.optionalNullable(s.float64()),
      cleanMaxWf: s.optionalNullable(s.float64()),
      pucKind: s.optionalNullable(s.string()),
      generalCategory: s.optionalNullable(s.string()),
      productFamily: s.optionalNullable(s.string()),
      productType: s.optionalNullable(s.string()),
      upc: s.optionalNullable(s.string()),
      component: s.optionalNullable(s.string()),
      functionCategory: s.optionalNullable(s.string()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      pucClassificationMethod: s.optionalNullable(s.string()),
      pucShort: s.optionalNullable(s.string()),
      pucCombined: s.optionalNullable(s.string()),
    },
    { additionalProperties: s.json() },
  );
