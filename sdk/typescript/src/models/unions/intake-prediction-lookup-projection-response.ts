import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  intakePredictionDetailResponseSchema,
  type IntakePredictionDetailResponse,
} from "../intake-prediction-detail-response.js";
import {
  intakePredictionSeem3ConsensusPathTilesResponseSchema,
  type IntakePredictionSeem3ConsensusPathTilesResponse,
} from "../intake-prediction-seem3-consensus-path-tiles-response.js";

/** Exposure prediction row for search by CiChem ID; the projection property selects the variant. */
export type IntakePredictionLookupProjectionResponse =
  | (IntakePredictionDetailResponse & { projection: "detail" })
  | (IntakePredictionSeem3ConsensusPathTilesResponse & { projection: "seem3-consensus-path-tiles" });

export const intakePredictionLookupProjectionResponseSchema: Schema<IntakePredictionLookupProjectionResponse> =
  s.discriminatedUnion<IntakePredictionLookupProjectionResponse>("projection", {
    detail: intakePredictionDetailResponseSchema,
    "seem3-consensus-path-tiles": intakePredictionSeem3ConsensusPathTilesResponseSchema,
  });
