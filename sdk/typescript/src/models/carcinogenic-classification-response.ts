import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Hazard carcinogenic classification record */
export type CarcinogenicClassificationResponse = {
  /** Date when data was exported from database version */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** Chemical Insights Unique Chemical ID */
  cichemId: string;
  /** DSSTox generic substance ID */
  dtxsid: string;
  /** The institution or group that the observation was taken from to insert into toxval */
  source?: string | null;
  /** The way in which the study group was exposed to the chemical being studied */
  exposureRoute?: string | null;
  /** Web link to the source */
  sourceUrl?: string | null;
  /** TBD */
  citation?: string | null;
  /** TBD */
  studyYear?: string | null;
  /** TBD */
  reportYear?: string | null;
  /** Autoincrement unique record identifier column */
  id: number;
  /** TBD */
  carcinogenicClassification?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const carcinogenicClassificationResponseSchema: Schema<CarcinogenicClassificationResponse> =
  s.object<CarcinogenicClassificationResponse>(
    {
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      cichemId: s.string(),
      dtxsid: s.string(),
      source: s.optionalNullable(s.string()),
      exposureRoute: s.optionalNullable(s.string()),
      sourceUrl: s.optionalNullable(s.string()),
      citation: s.optionalNullable(s.string()),
      studyYear: s.optionalNullable(s.string()),
      reportYear: s.optionalNullable(s.string()),
      id: s.int(),
      carcinogenicClassification: s.optionalNullable(s.string()),
    },
    { additionalProperties: s.json() },
  );
