import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Predicted functional use for chemicals in CiExpo-Use based on Quantitative Structure Use
 * Relationship models of Phillips et al., doi: 10.1039/C6GC02744J
 */
export type PredictedFunctionalUseResponse = {
  /** Table primary key */
  id: number;
  /** Chemical Insights Registry of Chemicals Identifier */
  cichemId: string;
  /** Harmonized functional use as defined in Phillips et al., doi: 10.1039/C6GC02744J */
  harmonizedFunctionalUse?: string | null;
  /**
   * Probability of the chemical having the harmonized functional use, as predicted by the QSUR
   * model in Phillips et al., doi: 10.1039/C6GC02744J
   */
  probability?: number | null;
  /** Date exported from database */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const predictedFunctionalUseResponseSchema: Schema<PredictedFunctionalUseResponse> =
  s.object<PredictedFunctionalUseResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      harmonizedFunctionalUse: s.optionalNullable(s.string()),
      probability: s.optionalNullable(s.float64()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
