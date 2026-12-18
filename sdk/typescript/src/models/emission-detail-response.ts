import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Detailed response for emission data with all available fields */
export type EmissionDetailResponse = {
  /** Emission record ID */
  id: number;
  /** Chemical identifier */
  cichemId: string;
  /** DSSTox substance identifier */
  dtxsid: string;
  /** Reported chemical name */
  reportedChemicalName?: string | null;
  /** Reported chemical identifier from source */
  reportedChemicalId?: string | null;
  /** Compartment and activity type */
  compartmentActivity?: string | null;
  /** Reported emission amount */
  reportedAmount?: number | null;
  /** Units of measurement */
  units?: string | null;
  /** Emission amount normalized to kilograms */
  kgAmount?: number | null;
  /** Country or region */
  countryRegion?: string | null;
  /** Reporting year */
  year?: string | null;
  /** Data source name */
  sourceName?: string | null;
  /** State or province associated with the emission record */
  stateProvince?: string | null;
  /** Short source name */
  shortName?: string | null;
  /** Source type classification */
  sourceType?: string | null;
  /** Source description */
  description?: string | null;
  /** Source reference link */
  link?: string | null;
  /** Export date of the data */
  exportDate: Date;
  /** Data version */
  dataVersion: string;
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const emissionDetailResponseSchema: Schema<EmissionDetailResponse> = s.object<EmissionDetailResponse>(
  {
    id: s.int(),
    cichemId: s.string(),
    dtxsid: s.string(),
    reportedChemicalName: s.optionalNullable(s.string()),
    reportedChemicalId: s.optionalNullable(s.string()),
    compartmentActivity: s.optionalNullable(s.string()),
    reportedAmount: s.optionalNullable(s.float64()),
    units: s.optionalNullable(s.string()),
    kgAmount: s.optionalNullable(s.float64()),
    countryRegion: s.optionalNullable(s.string()),
    year: s.optionalNullable(s.string()),
    sourceName: s.optionalNullable(s.string()),
    stateProvince: s.optionalNullable(s.string()),
    shortName: s.optionalNullable(s.string()),
    sourceType: s.optionalNullable(s.string()),
    description: s.optionalNullable(s.string()),
    link: s.optionalNullable(s.string()),
    exportDate: s.dateTime(),
    dataVersion: s.string(),
    projection: s.defaulted(s.literal("detail"), "detail"),
  },
  { additionalProperties: s.json() },
);
