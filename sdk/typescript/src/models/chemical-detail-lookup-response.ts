import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  chemicalDetailFullResponseSchema,
  type ChemicalDetailFullResponse,
} from "./chemical-detail-full-response.js";

/** Lookup response wrapper for chemical details */
export type ChemicalDetailLookupResponse = {
  /** Chemical details records */
  data?: ChemicalDetailFullResponse[];
  /** Total number of records returned */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalDetailLookupResponseSchema: Schema<ChemicalDetailLookupResponse> =
  s.object<ChemicalDetailLookupResponse>(
    {
      data: s.optional(s.array(s.lazy(() => chemicalDetailFullResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
