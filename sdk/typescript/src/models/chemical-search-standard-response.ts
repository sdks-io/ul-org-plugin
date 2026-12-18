import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Chemical search row from dp.dp_chemical_search (standard projection) */
export type ChemicalSearchStandardResponse = {
  /** Data Platform surrogate key */
  id: number;
  /** Formatted checksum string ID for chemical */
  cichemId: string;
  /** CAS Registry Number of the chemical */
  casrn: string;
  /** SMILES representation of the compound (nullable) */
  smiles?: string | null;
  /** Preferred name of the chemical */
  preferredName: string;
  /** Category of the searchable name or identifier the value belongs to (search_name) */
  searchName?: string | null;
  /** Searchable name or identifier value (search_value) that matched the input */
  searchValue?: string | null;
  /** Match ranking of the search value (lower ranks first) */
  rank?: number | null;
  /** Whether a structure image is available for the chemical */
  hasStructureImage?: boolean | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalSearchStandardResponseSchema: Schema<ChemicalSearchStandardResponse> =
  s.object<ChemicalSearchStandardResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      casrn: s.string(),
      smiles: s.optionalNullable(s.string()),
      preferredName: s.string(),
      searchName: s.optionalNullable(s.string()),
      searchValue: s.optionalNullable(s.string()),
      rank: s.optionalNullable(s.int()),
      hasStructureImage: s.optionalNullable(s.boolean()),
    },
    { additionalProperties: s.json() },
  );
