import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** TK data availability summary for a chemical across different tables */
export type TkExecSummaryResponse = {
  /** Name of the table being checked */
  tableName?: string;
  /** Whether data exists in this table for the chemical */
  result?: boolean;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const tkExecSummaryResponseSchema: Schema<TkExecSummaryResponse> = s.object<TkExecSummaryResponse>(
  {
    tableName: s.optional(s.string()),
    result: s.optional(s.boolean()),
  },
  { additionalProperties: s.json() },
);
