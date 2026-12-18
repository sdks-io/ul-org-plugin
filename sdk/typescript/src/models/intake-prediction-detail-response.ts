import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Predicted exposures from the SEEM framework for chemicals (detail projection) */
export type IntakePredictionDetailResponse = {
  /** Table primary key */
  id: number;
  /** EPA DSSTox Substance Identifier */
  dtxsid: string;
  /** Chemical Insights Chemical Identifier */
  cichemId: string;
  /** Chemical within SEEM domain */
  inSeemAd?: boolean | null;
  /** Lower (2.5 percentile) credible interval on median exposure prediction */
  p25?: number | null;
  /** Median exposure prediction */
  p50?: number | null;
  /** Upper (97.5 percentile) credible interval on median exposure prediction */
  p975?: number | null;
  /** Cohort associated with prediction */
  demographic?: string | null;
  /** Exposure prediction method */
  method?: string | null;
  /** Full name of exposure prediction method */
  fullName?: string | null;
  /** Year of publication */
  year?: string | null;
  /** Publication associated with prediction */
  reference?: string | null;
  /** DOI of publication */
  doi?: string | null;
  /** Metric units */
  units?: string | null;
  /** Type of exposure prediction */
  type?: string | null;
  /** Percentile of prediction for chemical within method and demographic */
  methodDemographicPercentile?: number | null;
  /** Rank of the exposure for the chemical within method and demographic */
  methodDemographicRank?: number | null;
  /** Flag for a chemical with SEEM p97_5 > 0.1 */
  highSeem?: boolean | null;
  /** Date exported from database */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const intakePredictionDetailResponseSchema: Schema<IntakePredictionDetailResponse> =
  s.object<IntakePredictionDetailResponse>(
    {
      id: s.int(),
      dtxsid: s.string(),
      cichemId: s.string(),
      inSeemAd: s.optionalNullable(s.boolean()),
      p25: s.optionalNullable(s.float64()),
      p50: s.optionalNullable(s.float64()),
      p975: s.optionalNullable(s.float64()),
      demographic: s.optionalNullable(s.string()),
      method: s.optionalNullable(s.string()),
      fullName: s.optionalNullable(s.string()),
      year: s.optionalNullable(s.string()),
      reference: s.optionalNullable(s.string()),
      doi: s.optionalNullable(s.string()),
      units: s.optionalNullable(s.string()),
      type: s.optionalNullable(s.string()),
      methodDemographicPercentile: s.optionalNullable(s.float64()),
      methodDemographicRank: s.optionalNullable(s.int()),
      highSeem: s.optionalNullable(s.boolean()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("detail"), "detail"),
      _keysMap: {
        p25: "p2_5",
        p975: "p97_5",
      },
    },
    { additionalProperties: s.json() },
  );
