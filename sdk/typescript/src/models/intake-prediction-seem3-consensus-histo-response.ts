import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type IntakePredictionSeem3ConsensusHistoResponse = {
  /** Chemical Insights Chemical Identifier */
  cichemId: string;
  /** Median exposure prediction */
  p50?: number | null;
  /** @default "seem3-consensus-histo" */
  projection?: "seem3-consensus-histo";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const intakePredictionSeem3ConsensusHistoResponseSchema: Schema<IntakePredictionSeem3ConsensusHistoResponse> =
  s.object<IntakePredictionSeem3ConsensusHistoResponse>(
    {
      cichemId: s.string(),
      p50: s.optionalNullable(s.float64()),
      projection: s.defaulted(s.literal("seem3-consensus-histo"), "seem3-consensus-histo"),
    },
    { additionalProperties: s.json() },
  );
