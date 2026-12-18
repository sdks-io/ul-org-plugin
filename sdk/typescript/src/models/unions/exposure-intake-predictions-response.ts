import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  intakePredictionListResponseInternalSchema,
  intakePredictionListResponseSchema,
  type IntakePredictionListResponse,
} from "../intake-prediction-list-response.js";
import {
  intakePredictionSeem3ConsensusHistoResponseSchema,
  type IntakePredictionSeem3ConsensusHistoResponse,
} from "../intake-prediction-seem3-consensus-histo-response.js";

export type ExposureIntakePredictionsResponse =
  | IntakePredictionListResponse
  | IntakePredictionSeem3ConsensusHistoResponse[];

export const exposureIntakePredictionsResponseInternalSchema: Schema<ExposureIntakePredictionsResponse> =
  s.of<ExposureIntakePredictionsResponse>(
    s.union([
      s.lazy(() => intakePredictionListResponseInternalSchema),
      s.array(s.lazy(() => intakePredictionSeem3ConsensusHistoResponseSchema)),
    ]),
  );

export const exposureIntakePredictionsResponseSchema: Schema<ExposureIntakePredictionsResponse> =
  s.lazySchema(() =>
    s.of<ExposureIntakePredictionsResponse>(
      s.union([
        s.lazy(() => intakePredictionListResponseSchema),
        s.array(s.lazy(() => intakePredictionSeem3ConsensusHistoResponseSchema)),
      ]),
    ),
  );
