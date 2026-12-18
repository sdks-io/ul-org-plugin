import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Cipher mBC distribution histogram projection: active-hit assay endpoint name and AC50 potency.
 */
export type McRepresentativeSampleNavigatorMbcDistHistoResponse = {
  /** CIChem checksum chemical identifier used to join to CIRI chemical records */
  cichemId: string;
  /** DSSTox substance identifier (DTXSID) for the tested chemical */
  dsstoxSubstanceId?: string | null;
  /** Name of the assay component endpoint (aeid) */
  assayComponentEndpointName?: string | null;
  /** Half-maximal activity concentration, AC50 (uM) */
  ac50?: number | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const mcRepresentativeSampleNavigatorMbcDistHistoResponseSchema: Schema<McRepresentativeSampleNavigatorMbcDistHistoResponse> =
  s.object<McRepresentativeSampleNavigatorMbcDistHistoResponse>(
    {
      cichemId: s.string(),
      dsstoxSubstanceId: s.optionalNullable(s.string()),
      assayComponentEndpointName: s.optionalNullable(s.string()),
      ac50: s.optionalNullable(s.float64()),
    },
    { additionalProperties: s.json() },
  );
