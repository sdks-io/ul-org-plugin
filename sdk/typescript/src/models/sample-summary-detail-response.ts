import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Sample summary detailed response with all available fields */
export type SampleSummaryDetailResponse = {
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
  /** Harmonized medium classification */
  harmonizedMedium?: string | null;
  /** Number of detections */
  detectionCount?: number | null;
  /** Number of measurements */
  measurementCount?: number | null;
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

export const sampleSummaryDetailResponseSchema: Schema<SampleSummaryDetailResponse> =
  s.object<SampleSummaryDetailResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      dtxsid: s.string(),
      reportedChemicalName: s.optionalNullable(s.string()),
      reportedCasrn: s.optionalNullable(s.string()),
      reportedMedium: s.optionalNullable(s.string()),
      reportedSpecies: s.optionalNullable(s.string()),
      harmonizedMedium: s.optionalNullable(s.string()),
      detectionCount: s.optionalNullable(s.int()),
      measurementCount: s.optionalNullable(s.int()),
      fullSourceName: s.optionalNullable(s.string()),
      shortSourceName: s.optionalNullable(s.string()),
      sourceDescription: s.optionalNullable(s.string()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
