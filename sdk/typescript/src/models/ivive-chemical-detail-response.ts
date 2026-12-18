import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** IVIVE chemicals detail projection with all columns */
export type IviveChemicalDetailResponse = {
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
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const iviveChemicalDetailResponseSchema: Schema<IviveChemicalDetailResponse> =
  s.object<IviveChemicalDetailResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      chempropProperty: s.optionalNullable(s.string()),
      chempropValue: s.optionalNullable(s.string()),
      exportDate: s.dateOnly(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
