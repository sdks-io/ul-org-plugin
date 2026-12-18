import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Summary of industrial use North American Industry Classification System categories in EPA CDR */
export type CdrIndustrialSummaryResponse = {
  /** Table primary key */
  id: number;
  /** Chemical Insights Registry of Chemicals Identifier */
  cichemId: string;
  /** NAICS code associated with chemical use in industrial processing, as reported in EPA CDR */
  naics?: string | null;
  /** Number of CDR facilities reporting category */
  numFacilities?: number | null;
  /** Date exported from database */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** Short category name */
  shortCategory?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const cdrIndustrialSummaryResponseSchema: Schema<CdrIndustrialSummaryResponse> =
  s.object<CdrIndustrialSummaryResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      naics: s.optionalNullable(s.string()),
      numFacilities: s.optionalNullable(s.int()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      shortCategory: s.optionalNullable(s.string()),
    },
    { additionalProperties: s.json() },
  );
