import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Aggregated chemical property values by property name for a cichem_id */
export type ChemicalPropertyCipherChemPropsResponse = {
  /** Chemical identifier (cichem_id) */
  cichemId: string;
  /** Property name */
  propertyName?: string | null;
  /** Median property value for the property set */
  propertyValue?: number | null;
  /** Units for the aggregated property value */
  unitsStd?: string | null;
  /** Total number of matching records in the grouped set */
  numRecords?: number | null;
  /** Property description */
  description?: string | null;
  /** Whether the source values are empirical or predicted */
  propertyType?: string | null;
  /** Original source records aggregated into one property bucket as a JSON array */
  originalRecords?: unknown;
  /** Projection discriminator identifying this response variant @default "cipher-chem-props" */
  projection?: "cipher-chem-props";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalPropertyCipherChemPropsResponseSchema: Schema<ChemicalPropertyCipherChemPropsResponse> =
  s.object<ChemicalPropertyCipherChemPropsResponse>(
    {
      cichemId: s.string(),
      propertyName: s.optionalNullable(s.string()),
      propertyValue: s.optionalNullable(s.float64()),
      unitsStd: s.optionalNullable(s.string()),
      numRecords: s.optionalNullable(s.int()),
      description: s.optionalNullable(s.string()),
      propertyType: s.optionalNullable(s.string()),
      originalRecords: s.optional(s.unknown()),
      projection: s.defaulted(s.literal("cipher-chem-props"), "cipher-chem-props"),
    },
    { additionalProperties: s.json() },
  );
