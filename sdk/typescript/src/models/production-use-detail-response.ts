import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Detailed response for production and use volume data with all available fields */
export type ProductionUseDetailResponse = {
  /** Production/use record ID */
  id: number;
  /** Chemical identifier */
  cichemId: string;
  /** DSSTox substance identifier */
  dtxsid: string;
  /** Reported chemical name */
  reportedChemicalName?: string | null;
  /** Reported chemical identifier from source */
  reportedChemicalId?: string | null;
  /** Volume type (e.g., production, use) */
  volumeType?: string | null;
  /** Reported minimum amount */
  reportedMinAmount?: number | null;
  /** Reported central (typical) amount */
  reportedCentralAmount?: number | null;
  /** Reported maximum amount */
  reportedMaxAmount?: number | null;
  /** Units of measurement */
  units?: string | null;
  /** Country or region */
  countryRegion?: string | null;
  /** Reporting year */
  year?: string | null;
  /** Indicates if central value represents bin geometric mean (1=yes, 0=no) */
  centralIsBinGm?: number | null;
  /** Maximum amount normalized to kilograms */
  kgMax?: number | null;
  /** Minimum amount normalized to kilograms */
  kgMin?: number | null;
  /** Central amount normalized to kilograms */
  kgCentral?: number | null;
  /** Country/region type classification */
  countryRegionType?: string | null;
  /** Data source name */
  sourceName?: string | null;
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

export const productionUseDetailResponseSchema: Schema<ProductionUseDetailResponse> =
  s.object<ProductionUseDetailResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      dtxsid: s.string(),
      reportedChemicalName: s.optionalNullable(s.string()),
      reportedChemicalId: s.optionalNullable(s.string()),
      volumeType: s.optionalNullable(s.string()),
      reportedMinAmount: s.optionalNullable(s.float64()),
      reportedCentralAmount: s.optionalNullable(s.float64()),
      reportedMaxAmount: s.optionalNullable(s.float64()),
      units: s.optionalNullable(s.string()),
      countryRegion: s.optionalNullable(s.string()),
      year: s.optionalNullable(s.string()),
      centralIsBinGm: s.optionalNullable(s.int()),
      kgMax: s.optionalNullable(s.float64()),
      kgMin: s.optionalNullable(s.float64()),
      kgCentral: s.optionalNullable(s.float64()),
      countryRegionType: s.optionalNullable(s.string()),
      sourceName: s.optionalNullable(s.string()),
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
