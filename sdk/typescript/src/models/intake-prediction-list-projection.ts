import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const IntakePredictionListProjection = {
  Seem3ConsensusHisto: "seem3-consensus-histo",
} as const;
export type IntakePredictionListProjection =
  | (typeof IntakePredictionListProjection)[keyof typeof IntakePredictionListProjection]
  | (string & {});

export const intakePredictionListProjectionSchema: EnumSchema<IntakePredictionListProjection> =
  s.enumOf<IntakePredictionListProjection>(IntakePredictionListProjection);
