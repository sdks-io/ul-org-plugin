import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type IntakeSummaryResponse = {
  /** Demographic percentile for inference data */
  percentileInference?: number | null;
  /** Demographic rank for inference data */
  rankInference?: number | null;
  /** Total number of chemicals in inferences data with Total demographic */
  totalChemsInferences?: number | null;
  /** 50th percentile exposure value (p50) from inference data */
  exposureInference?: number | null;
  /** Method demographic percentile for prediction data */
  percentilePrediction?: number | null;
  /** Method demographic rank for prediction data */
  rankPrediction?: number | null;
  /**
   * Total number of chemicals in predictions data with Total demographic and SEEM3-Consensus method
   */
  totalChemsPredictions?: number | null;
  /** 50th percentile exposure value (p50) from prediction data */
  exposurePrediction?: number | null;
  /** Chemical Insights Registry of Chemicals Identifier */
  cichemId: string;
  /** Exposure prediction method */
  method?: string | null;
  /** Demographic group */
  demographic?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const intakeSummaryResponseSchema: Schema<IntakeSummaryResponse> = s.object<IntakeSummaryResponse>(
  {
    percentileInference: s.optionalNullable(s.float64()),
    rankInference: s.optionalNullable(s.float64()),
    totalChemsInferences: s.optionalNullable(s.int()),
    exposureInference: s.optionalNullable(s.float64()),
    percentilePrediction: s.optionalNullable(s.float64()),
    rankPrediction: s.optionalNullable(s.float64()),
    totalChemsPredictions: s.optionalNullable(s.int()),
    exposurePrediction: s.optionalNullable(s.float64()),
    cichemId: s.string(),
    method: s.optionalNullable(s.string()),
    demographic: s.optionalNullable(s.string()),
  },
  { additionalProperties: s.json() },
);
