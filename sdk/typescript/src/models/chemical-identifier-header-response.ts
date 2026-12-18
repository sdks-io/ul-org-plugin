import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Chemical identifier header-link row (header projection) */
export type ChemicalIdentifierHeaderResponse = {
  /** Name of identifier type (e.g., DTXSID, DTXCID, PubChem CID) */
  typeName?: string;
  /** Description of identifier type */
  typeDescription?: string;
  /** Chemical identifier value */
  value?: string;
  /** The substituted URL for this identifier */
  url?: string;
  /** Projection discriminator identifying this response variant @default "header" */
  projection?: "header";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalIdentifierHeaderResponseSchema: Schema<ChemicalIdentifierHeaderResponse> =
  s.object<ChemicalIdentifierHeaderResponse>(
    {
      typeName: s.optional(s.string()),
      typeDescription: s.optional(s.string()),
      value: s.optional(s.string()),
      url: s.optional(s.string()),
      projection: s.defaulted(s.literal("header"), "header"),
    },
    { additionalProperties: s.json() },
  );
