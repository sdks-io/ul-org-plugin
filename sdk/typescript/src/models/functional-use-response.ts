import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Functional use data for chemicals in CiExpo-Use */
export type FunctionalUseResponse = {
  /** Table primary key */
  id: number;
  /** Chemical Insights Registry of Chemicals Identifier */
  cichemId: string;
  /** Functional use as reported in source document */
  reportedFunctionalUse?: string | null;
  /** Chemical function category, either OECD harmonized category or custom harmonized category */
  functionCategory?: string | null;
  /** Title of source document reporting functional use */
  documentTitle?: string | null;
  /** Organization associated with source document */
  organization?: string | null;
  /** Type of source document */
  documentType?: string | null;
  /** Date of source document, if available */
  documentDate?: string | null;
  /** Date exported from database */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const functionalUseResponseSchema: Schema<FunctionalUseResponse> = s.object<FunctionalUseResponse>(
  {
    id: s.int(),
    cichemId: s.string(),
    reportedFunctionalUse: s.optionalNullable(s.string()),
    functionCategory: s.optionalNullable(s.string()),
    documentTitle: s.optionalNullable(s.string()),
    organization: s.optionalNullable(s.string()),
    documentType: s.optionalNullable(s.string()),
    documentDate: s.optionalNullable(s.string()),
    exportDate: s.dateTime(),
    dataVersion: s.string(),
  },
  { additionalProperties: s.json() },
);
