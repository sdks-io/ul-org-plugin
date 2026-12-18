import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Sample summary aggregated data for Navigator plot visualization */
export type SampleSummaryNavigatorPlotResponse = {
  /** Chemical identifier */
  cichemId: string;
  /** Short source name for grouping */
  shortSourceName?: string | null;
  /** Harmonized medium classification */
  harmonizedMedium?: string | null;
  /** Type of count: n_samples or n_detections */
  countType?: string | null;
  /** Human-readable count type label: Samples or Detections */
  countTypeLabel?: string | null;
  /** Count value for plotting (minimum 0.0001 for log scale) */
  countPlot?: number | null;
  /** @default "cipher-smpl-smry-plot" */
  projection?: "cipher-smpl-smry-plot";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const sampleSummaryNavigatorPlotResponseSchema: Schema<SampleSummaryNavigatorPlotResponse> =
  s.object<SampleSummaryNavigatorPlotResponse>(
    {
      cichemId: s.string(),
      shortSourceName: s.optionalNullable(s.string()),
      harmonizedMedium: s.optionalNullable(s.string()),
      countType: s.optionalNullable(s.string()),
      countTypeLabel: s.optionalNullable(s.string()),
      countPlot: s.optionalNullable(s.float64()),
      projection: s.defaulted(s.literal("cipher-smpl-smry-plot"), "cipher-smpl-smry-plot"),
    },
    { additionalProperties: s.json() },
  );
