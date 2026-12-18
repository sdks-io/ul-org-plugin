import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Minimum bioactive concentrations (MBC) and MBC-derived AEDs per substance. */
export type MinimumBioactivityResponse = {
  /** Surrogate bigint row key for this materialized view (ROW_NUMBER) */
  id: number;
  /** CIChem checksum chemical identifier used to join to CIRI chemical records */
  cichemId: string;
  /** DSSTox substance identifier (DTXSID) for the tested chemical */
  dsstoxSubstanceId?: string | null;
  /** Minimum bioactive concentration across the targeted assay battery (uM) */
  mbcTargetedBattery?: number | null;
  /** 5th-percentile ACC minimum bioactive concentration (uM) */
  mbcAccP05?: number | null;
  /** 5th-percentile AC50 minimum bioactive concentration (uM) */
  mbcAc50P05?: number | null;
  /** AED of the targeted-battery MBC, sum-of-clearances 50th-pct Css (mg/kg/day) */
  mbcTargetedBatteryAedSumcl50?: number | null;
  /** AED of the 5th-pct ACC MBC, sum-of-clearances 50th-pct Css (mg/kg/day) */
  mbcAccP05AedSumcl50?: number | null;
  /** AED of the 5th-pct AC50 MBC, sum-of-clearances 50th-pct Css (mg/kg/day) */
  mbcAc50P05AedSumcl50?: number | null;
  /** AED of the targeted-battery MBC, sum-of-clearances 95th-pct Css (mg/kg/day) */
  mbcTargetedBatteryAedSumcl95?: number | null;
  /** AED of the 5th-pct ACC MBC, sum-of-clearances 95th-pct Css (mg/kg/day) */
  mbcAccP05AedSumcl95?: number | null;
  /** AED of the 5th-pct AC50 MBC, sum-of-clearances 95th-pct Css (mg/kg/day) */
  mbcAc50P05AedSumcl95?: number | null;
  /** Date the source data were exported from invitrodb/HTTK */
  exportDate: Date;
  /** Version tag of the served data snapshot */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const minimumBioactivityResponseSchema: Schema<MinimumBioactivityResponse> =
  s.object<MinimumBioactivityResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      dsstoxSubstanceId: s.optionalNullable(s.string()),
      mbcTargetedBattery: s.optionalNullable(s.float64()),
      mbcAccP05: s.optionalNullable(s.float64()),
      mbcAc50P05: s.optionalNullable(s.float64()),
      mbcTargetedBatteryAedSumcl50: s.optionalNullable(s.float64()),
      mbcAccP05AedSumcl50: s.optionalNullable(s.float64()),
      mbcAc50P05AedSumcl50: s.optionalNullable(s.float64()),
      mbcTargetedBatteryAedSumcl95: s.optionalNullable(s.float64()),
      mbcAccP05AedSumcl95: s.optionalNullable(s.float64()),
      mbcAc50P05AedSumcl95: s.optionalNullable(s.float64()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
