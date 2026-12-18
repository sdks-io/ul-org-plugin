import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Study detection detailed response with all available fields including location, detection limits,
 * and references
 */
export type StudyDetectionDetailResponse = {
  /** Unique identifier */
  id: number;
  /** Chemical identifier */
  cichemId: string;
  /** DSSTox substance identifier */
  dtxsid: string;
  /** Reported chemical name */
  reportedChemicalName?: string | null;
  /** Reported CASRN */
  reportedCasrn?: string | null;
  /** Reported medium */
  reportedMedium?: string | null;
  /** Reported species */
  reportedSpecies?: string | null;
  /** Reported population */
  reportedPopulation?: string | null;
  /** Reported subpopulation */
  reportedSubpopulation?: string | null;
  /** Harmonized medium classification */
  harmonizedMedium?: string | null;
  /** Chemical study group identifier */
  chemicalStudygroupId?: string | null;
  /** Reported statistic type */
  reportedStatistic?: string | null;
  /** Reported result value */
  reportedResult?: string | null;
  /** Reported units */
  reportedUnits?: string | null;
  /** Reported dates */
  reportedDates?: string | null;
  /** Study years */
  years?: string | null;
  /** Cleaned/standardized units */
  cleanedUnits?: string | null;
  /** Limit of quantification */
  loq?: string | null;
  /** Limit of detection */
  lod?: string | null;
  /** Sample size */
  reportedN?: number | null;
  /** Number of detections */
  reportedNumDetects?: number | null;
  /** Detection rate */
  reportedDetectRate?: string | null;
  /** Detection note */
  detectNote?: string | null;
  /** Detection flag (0=not detected, 1=detected) */
  detected?: number | null;
  /** Reported location */
  reportedLocation?: string | null;
  /** Country */
  country?: string | null;
  /** State or province */
  stateOrProvince?: string | null;
  /** Reported reference */
  reportedReference?: string | null;
  /** Reported link/URL */
  reportedLink?: string | null;
  /** Full source name */
  fullSourceName?: string | null;
  /** Short source name */
  shortSourceName?: string | null;
  /** Source description */
  sourceDescription?: string | null;
  /** Export timestamp */
  exportDate: Date;
  /** Data version */
  dataVersion: string;
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const studyDetectionDetailResponseSchema: Schema<StudyDetectionDetailResponse> =
  s.object<StudyDetectionDetailResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      dtxsid: s.string(),
      reportedChemicalName: s.optionalNullable(s.string()),
      reportedCasrn: s.optionalNullable(s.string()),
      reportedMedium: s.optionalNullable(s.string()),
      reportedSpecies: s.optionalNullable(s.string()),
      reportedPopulation: s.optionalNullable(s.string()),
      reportedSubpopulation: s.optionalNullable(s.string()),
      harmonizedMedium: s.optionalNullable(s.string()),
      chemicalStudygroupId: s.optionalNullable(s.string()),
      reportedStatistic: s.optionalNullable(s.string()),
      reportedResult: s.optionalNullable(s.string()),
      reportedUnits: s.optionalNullable(s.string()),
      reportedDates: s.optionalNullable(s.string()),
      years: s.optionalNullable(s.string()),
      cleanedUnits: s.optionalNullable(s.string()),
      loq: s.optionalNullable(s.string()),
      lod: s.optionalNullable(s.string()),
      reportedN: s.optionalNullable(s.int()),
      reportedNumDetects: s.optionalNullable(s.int()),
      reportedDetectRate: s.optionalNullable(s.string()),
      detectNote: s.optionalNullable(s.string()),
      detected: s.optionalNullable(s.int()),
      reportedLocation: s.optionalNullable(s.string()),
      country: s.optionalNullable(s.string()),
      stateOrProvince: s.optionalNullable(s.string()),
      reportedReference: s.optionalNullable(s.string()),
      reportedLink: s.optionalNullable(s.string()),
      fullSourceName: s.optionalNullable(s.string()),
      shortSourceName: s.optionalNullable(s.string()),
      sourceDescription: s.optionalNullable(s.string()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
