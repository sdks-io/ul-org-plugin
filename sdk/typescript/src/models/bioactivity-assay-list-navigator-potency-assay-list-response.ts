import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Compact potency-by-assay-list navigator view: representative-sample, high-confidence active hits
 * (hitc >= 0.9) with AC50/cytotoxicity potency and their log10 values.
 */
export type BioactivityAssayListNavigatorPotencyAssayListResponse = {
  /** CIChem checksum chemical identifier used to join to CIRI chemical records */
  cichemId: string;
  /** Assay collection (list) name */
  assayListName?: string | null;
  /** Name of the assay component endpoint (aeid) */
  assayComponentEndpointName?: string | null;
  /** Half-maximal activity concentration, AC50 (uM) */
  ac50?: number | null;
  /** Log10 of the AC50 concentration */
  log10Ac50?: number | null;
  /** Cytotoxicity burst median concentration (uM) */
  cytotoxMedianUm?: number | null;
  /** Log10 of the median cytotoxicity burst concentration */
  log10CytotoxMedianUm?: number | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivityAssayListNavigatorPotencyAssayListResponseSchema: Schema<BioactivityAssayListNavigatorPotencyAssayListResponse> =
  s.object<BioactivityAssayListNavigatorPotencyAssayListResponse>(
    {
      cichemId: s.string(),
      assayListName: s.optionalNullable(s.string()),
      assayComponentEndpointName: s.optionalNullable(s.string()),
      ac50: s.optionalNullable(s.float64()),
      log10Ac50: s.optionalNullable(s.float64()),
      cytotoxMedianUm: s.optionalNullable(s.float64()),
      log10CytotoxMedianUm: s.optionalNullable(s.float64()),
    },
    { additionalProperties: s.json() },
  );
