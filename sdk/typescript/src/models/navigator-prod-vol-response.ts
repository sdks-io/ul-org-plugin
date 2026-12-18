import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Cipher production volume response with formatted display fields */
export type NavigatorProdVolResponse = {
  /** Chemical identifier */
  cichemId: string;
  /** Reported chemical identifier */
  reportedChemicalId?: string | null;
  /** Country/region type with formatted line breaks */
  countryRegionType?: string | null;
  /** Year as integer */
  year?: number | null;
  /** Central amount normalized to kilograms */
  kgCentral?: number | null;
  /** Minimum amount normalized to kilograms */
  kgMin?: number | null;
  /** Maximum amount normalized to kilograms */
  kgMax?: number | null;
  /** Formatted hover text with region, year, and volume details */
  hoverText?: string | null;
  /** @default "cipher-prod-vol" */
  projection?: "cipher-prod-vol";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const navigatorProdVolResponseSchema: Schema<NavigatorProdVolResponse> =
  s.object<NavigatorProdVolResponse>(
    {
      cichemId: s.string(),
      reportedChemicalId: s.optionalNullable(s.string()),
      countryRegionType: s.optionalNullable(s.string()),
      year: s.optionalNullable(s.int()),
      kgCentral: s.optionalNullable(s.float64()),
      kgMin: s.optionalNullable(s.float64()),
      kgMax: s.optionalNullable(s.float64()),
      hoverText: s.optionalNullable(s.string()),
      projection: s.defaulted(s.literal("cipher-prod-vol"), "cipher-prod-vol"),
    },
    { additionalProperties: s.json() },
  );
