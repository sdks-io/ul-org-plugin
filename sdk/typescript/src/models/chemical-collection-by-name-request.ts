import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type ChemicalCollectionByNameRequest = {
  name?: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalCollectionByNameRequestSchema: Schema<ChemicalCollectionByNameRequest> =
  s.object<ChemicalCollectionByNameRequest>(
    {
      name: s.optional(s.string()),
    },
    { additionalProperties: s.json() },
  );
