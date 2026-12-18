import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Summary of commercial or consumer use categories in EPA CDR */
export type CdrConsumerSummaryResponse = {
  /** Table primary key */
  id: number;
  /** Chemical Insights Registry of Chemicals Identifier */
  cichemId: string;
  /** Consumer or commercial product category in which chemical is used, as reported in EPA CDR */
  consumerCommercialProductCategory?: string | null;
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

export const cdrConsumerSummaryResponseSchema: Schema<CdrConsumerSummaryResponse> =
  s.object<CdrConsumerSummaryResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      consumerCommercialProductCategory: s.optionalNullable(s.string()),
      numFacilities: s.optionalNullable(s.int()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      shortCategory: s.optionalNullable(s.string()),
    },
    { additionalProperties: s.json() },
  );
