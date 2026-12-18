import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const IntakePredictionLookupProjection = {
  Detail: "detail",
  Seem3ConsensusPathTiles: "seem3-consensus-path-tiles",
} as const;
export type IntakePredictionLookupProjection =
  | (typeof IntakePredictionLookupProjection)[keyof typeof IntakePredictionLookupProjection]
  | (string & {});

export const intakePredictionLookupProjectionSchema: EnumSchema<IntakePredictionLookupProjection> =
  s.enumOf<IntakePredictionLookupProjection>(IntakePredictionLookupProjection);
