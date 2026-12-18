import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  chemicalSearchStandardResponseSchema,
  type ChemicalSearchStandardResponse,
} from "./chemical-search-standard-response.js";

/** Search response wrapper for chemical search standard projection */
export type ChemicalSearchStandardSearchResponse = {
  /** Chemical search records */
  data?: ChemicalSearchStandardResponse[];
  /** Total number of records returned */
  total?: number;
  /** Optional suggestions for related search values (populated only when no records are found) */
  suggestions?: string[];
  /**
   * Informational messages explaining why no records matched (populated only when no records are
   * found)
   */
  messages?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalSearchStandardSearchResponseSchema: Schema<ChemicalSearchStandardSearchResponse> =
  s.object<ChemicalSearchStandardSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => chemicalSearchStandardResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      messages: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
