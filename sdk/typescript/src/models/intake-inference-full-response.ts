import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Exposures inferred from biomonitoring */
export type IntakeInferenceFullResponse = {
  /** Table primary key */
  id: number;
  /** EPA DSSTox Substance Identifier */
  dtxsid: string;
  /** Chemical Insights Chemical Identifier */
  cichemId: string;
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
  /** Percentile of inference for chemical within demographic */
  demographicPercentile?: number | null;
  /** Rank of the exposure for the chemical within demographic */
  demographicRank?: number | null;
  /** Date exported from database */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const intakeInferenceFullResponseSchema: Schema<IntakeInferenceFullResponse> =
  s.object<IntakeInferenceFullResponse>(
    {
      id: s.int(),
      dtxsid: s.string(),
      cichemId: s.string(),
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
      demographicPercentile: s.optionalNullable(s.float64()),
      demographicRank: s.optionalNullable(s.int()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      _keysMap: {
        p25: "p2_5",
        p975: "p97_5",
      },
    },
    { additionalProperties: s.json() },
  );
