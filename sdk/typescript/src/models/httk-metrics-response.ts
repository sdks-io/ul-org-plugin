import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** HTTK and IVIVE metrics including chemical counts, in-vivo data, and HTTK measurements */
export type HttkMetricsResponse = {
  /** Metric group category */
  metricGroup?: string;
  /** Metric name within the group */
  metricName?: string;
  /** Count of records for this metric */
  resultCount?: number;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const httkMetricsResponseSchema: Schema<HttkMetricsResponse> = s.object<HttkMetricsResponse>(
  {
    metricGroup: s.optional(s.string()),
    metricName: s.optional(s.string()),
    resultCount: s.optional(s.int()),
  },
  { additionalProperties: s.json() },
);
