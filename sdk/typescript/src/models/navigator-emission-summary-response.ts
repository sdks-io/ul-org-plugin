import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Cipher emission summary with source, country/region grouping, and record count */
export type NavigatorEmissionSummaryResponse = {
  /** Source identifier */
  source?: string;
  /** Country or region */
  countryRegion?: string;
  /** Total number of records */
  totalRecords?: number;
  /** @default "cipher-emission-summary" */
  projection?: "cipher-emission-summary";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const navigatorEmissionSummaryResponseSchema: Schema<NavigatorEmissionSummaryResponse> =
  s.object<NavigatorEmissionSummaryResponse>(
    {
      source: s.optional(s.string()),
      countryRegion: s.optional(s.string()),
      totalRecords: s.optional(s.int()),
      projection: s.defaulted(s.literal("cipher-emission-summary"), "cipher-emission-summary"),
    },
    { additionalProperties: s.json() },
  );
