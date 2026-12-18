import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type PucDefinitionDetailResponse = {
  /** Table primary key */
  id: number;
  /** Product use category kind (e.g., formulation, article, occupation) */
  pucKind?: string | null;
  /** Product use category general category */
  generalCategory?: string | null;
  /** Product Use category product family */
  productFamily?: string | null;
  /** Product use category product type */
  productType?: string | null;
  /** Product Use Category definition */
  pucDefinition?: string | null;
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

export const pucDefinitionDetailResponseSchema: Schema<PucDefinitionDetailResponse> =
  s.object<PucDefinitionDetailResponse>(
    {
      id: s.int(),
      pucKind: s.optionalNullable(s.string()),
      generalCategory: s.optionalNullable(s.string()),
      productFamily: s.optionalNullable(s.string()),
      productType: s.optionalNullable(s.string()),
      pucDefinition: s.optionalNullable(s.string()),
      pucShort: s.optionalNullable(s.string()),
      pucCombined: s.optionalNullable(s.string()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
