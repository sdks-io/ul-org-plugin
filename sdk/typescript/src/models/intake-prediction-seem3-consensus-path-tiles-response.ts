import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type IntakePredictionSeem3ConsensusPathTilesResponse = {
  /** Chemical Insights Chemical Identifier */
  cichemId: string;
  /** Probability of dietary pathway from SEEM framework, rounded to two decimal places */
  probabilityDietary?: number | null;
  /**
   * Probability of residential/consumer pathway from SEEM framework, rounded to two decimal places
   */
  probabilityResidential?: number | null;
  /**
   * Probability of far field pesticide pathway from SEEM framework, rounded to two decimal places
   */
  probabilityFfpesticide?: number | null;
  /** Probability of industrial pathway from SEEM framework, rounded to two decimal places */
  probabilityIndustrial?: number | null;
  /** Chemical within SEEM domain; null when no matching SEEM3-Consensus prediction exists */
  inSeemAd?: boolean | null;
  /** @default "seem3-consensus-path-tiles" */
  projection?: "seem3-consensus-path-tiles";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const intakePredictionSeem3ConsensusPathTilesResponseSchema: Schema<IntakePredictionSeem3ConsensusPathTilesResponse> =
  s.object<IntakePredictionSeem3ConsensusPathTilesResponse>(
    {
      cichemId: s.string(),
      probabilityDietary: s.optionalNullable(s.float64()),
      probabilityResidential: s.optionalNullable(s.float64()),
      probabilityFfpesticide: s.optionalNullable(s.float64()),
      probabilityIndustrial: s.optionalNullable(s.float64()),
      inSeemAd: s.optionalNullable(s.boolean()),
      projection: s.defaulted(s.literal("seem3-consensus-path-tiles"), "seem3-consensus-path-tiles"),
    },
    { additionalProperties: s.json() },
  );
