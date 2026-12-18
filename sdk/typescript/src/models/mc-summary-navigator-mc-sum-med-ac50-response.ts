import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Cipher mc summary median AC50 projection: cichem/DTXSID, median AC50, and its log10. */
export type McSummaryNavigatorMcSumMedAc50Response = {
  cichemId: string;
  dsstoxSubstanceId?: string | null;
  medianAc50?: number | null;
  log10MedianAc50?: number | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const mcSummaryNavigatorMcSumMedAc50ResponseSchema: Schema<McSummaryNavigatorMcSumMedAc50Response> =
  s.object<McSummaryNavigatorMcSumMedAc50Response>(
    {
      cichemId: s.string(),
      dsstoxSubstanceId: s.optionalNullable(s.string()),
      medianAc50: s.optionalNullable(s.float64()),
      log10MedianAc50: s.optionalNullable(s.float64()),
    },
    { additionalProperties: s.json() },
  );
