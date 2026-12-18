import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** IVIVE chemicals Cipher projection with display-formatted values for UI consumption */
export type IviveChemicalNavigatorResponse = {
  /** Surrogate row identifier for the materialized view. */
  id: number;
  /** Internal chemical identifier used by Chemical Insights. */
  cichemId: string;
  /** Name of the physico-chemical property (e.g. molecular weight, logP, pKa). */
  chempropProperty?: string | null;
  /** Value of the physico-chemical property. */
  chempropValue?: string | null;
  /** Date this materialized view was refreshed/exported. */
  exportDate: string;
  /** Semantic version of the data contract for this materialized view. */
  dataVersion: string;
  /**
   * Display-formatted value with business logic applied for UI rendering. Format varies by
   * property: logP shows 'logP: {value}', logHenry includes volatility classification,
   * plasmaIonization shows capitalized value with pH suffix, pKa fields show equilibria or absence
   * message, logD74 and logMA have descriptive prefixes. Returns null for unrecognized properties.
   */
  displayValue?: string | null;
  /** @default "cipher-ivive-chemicals" */
  projection?: "cipher-ivive-chemicals";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const iviveChemicalNavigatorResponseSchema: Schema<IviveChemicalNavigatorResponse> =
  s.object<IviveChemicalNavigatorResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      chempropProperty: s.optionalNullable(s.string()),
      chempropValue: s.optionalNullable(s.string()),
      exportDate: s.dateOnly(),
      dataVersion: s.string(),
      displayValue: s.optionalNullable(s.string()),
      projection: s.defaulted(s.literal("cipher-ivive-chemicals"), "cipher-ivive-chemicals"),
    },
    { additionalProperties: s.json() },
  );
