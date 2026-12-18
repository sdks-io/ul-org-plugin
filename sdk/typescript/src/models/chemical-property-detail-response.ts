import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Detail projection of chemical properties using the current v1 schema */
export type ChemicalPropertyDetailResponse = {
  /** Internal record identifier */
  id: number;
  /** Chemical identifier (cichem_id) */
  cichemId: string;
  /** Data export date (ISO-8601 timestamp) */
  exportDate: Date;
  /** Data version */
  dataVersion: string;
  /** Standardized property value */
  valueStd?: number | null;
  /** Standard units for value_std */
  unitsStd?: string | null;
  /** Numeric property value before unit standardization */
  originalValue?: number | null;
  /** Units reported by the source */
  originalUnits?: string | null;
  /** Record-level metadata as JSON; structure varies by source */
  details?: unknown;
  /** Source name for the record */
  sourceName?: string | null;
  /** Full citation or reference text for the source */
  sourceText?: string | null;
  /** URL associated with the source */
  url?: string | null;
  /** Whether the record is empirical/measured */
  empirical?: boolean | null;
  /** Name of the property */
  propertyName?: string | null;
  /** Description of the property */
  description?: string | null;
  /** QC level for the record */
  qcLevel?: string | null;
  /** QC level description */
  qcDescription?: string | null;
  /** Projection discriminator identifying this response variant @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalPropertyDetailResponseSchema: Schema<ChemicalPropertyDetailResponse> =
  s.object<ChemicalPropertyDetailResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      valueStd: s.optionalNullable(s.float64()),
      unitsStd: s.optionalNullable(s.string()),
      originalValue: s.optionalNullable(s.float64()),
      originalUnits: s.optionalNullable(s.string()),
      details: s.optional(s.unknown()),
      sourceName: s.optionalNullable(s.string()),
      sourceText: s.optionalNullable(s.string()),
      url: s.optionalNullable(s.string()),
      empirical: s.optionalNullable(s.boolean()),
      propertyName: s.optionalNullable(s.string()),
      description: s.optionalNullable(s.string()),
      qcLevel: s.optionalNullable(s.string()),
      qcDescription: s.optionalNullable(s.string()),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
