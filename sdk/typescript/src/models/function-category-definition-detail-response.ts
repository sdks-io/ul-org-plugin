import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type FunctionCategoryDefinitionDetailResponse = {
  /** Table primary key */
  id: number;
  /** Chemical function category, either OECD harmonized category or custom harmonized category */
  functionCategory?: string | null;
  /** Function category definition */
  functionCategoryDefinition?: string | null;
  /** Date exported from database */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const functionCategoryDefinitionDetailResponseSchema: Schema<FunctionCategoryDefinitionDetailResponse> =
  s.object<FunctionCategoryDefinitionDetailResponse>(
    {
      id: s.int(),
      functionCategory: s.optionalNullable(s.string()),
      functionCategoryDefinition: s.optionalNullable(s.string()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
