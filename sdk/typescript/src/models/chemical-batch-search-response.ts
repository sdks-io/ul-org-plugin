import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * One row of a batch chemical search, one per submitted input value; unmatched inputs carry
 * suggestions and a no-match message
 */
export type ChemicalBatchSearchResponse = {
  /** Data Platform surrogate key of the matched search row */
  id?: number | null;
  /** Formatted checksum string ID for chemical */
  cichemId?: string | null;
  /** CAS Registry Number of the chemical */
  casrn?: string | null;
  /** SMILES representation of the compound */
  smiles?: string | null;
  /** Preferred name of the chemical */
  preferredName?: string | null;
  /** Category of the searchable name or identifier the value belongs to; null for unmatched rows */
  searchName?: string | null;
  /** Searchable name or identifier value that matched the input; null for unmatched rows */
  searchValue?: string | null;
  /** Whether this nonblank cichemId was already returned earlier in this batch */
  isDuplicate?: boolean;
  /** Existing no-match messages joined by a space; empty for matched rows */
  searchMsg?: string;
  /** Suggestions for unmatched input; empty for matched rows */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalBatchSearchResponseSchema: Schema<ChemicalBatchSearchResponse> =
  s.object<ChemicalBatchSearchResponse>(
    {
      id: s.optionalNullable(s.int()),
      cichemId: s.optionalNullable(s.string()),
      casrn: s.optionalNullable(s.string()),
      smiles: s.optionalNullable(s.string()),
      preferredName: s.optionalNullable(s.string()),
      searchName: s.optionalNullable(s.string()),
      searchValue: s.optionalNullable(s.string()),
      isDuplicate: s.optional(s.boolean()),
      searchMsg: s.optional(s.string()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
