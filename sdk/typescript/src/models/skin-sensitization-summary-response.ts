import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Skin sensitization search result */
export type SkinSensitizationSummaryResponse = {
  /** Chemical Insights Unique Chemical ID */
  cichemId: string;
  /** Common name of the species */
  species?: string | null;
  /** The institution or group that the observation was taken from to insert into toxval */
  source?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const skinSensitizationSummaryResponseSchema: Schema<SkinSensitizationSummaryResponse> =
  s.object<SkinSensitizationSummaryResponse>(
    {
      cichemId: s.string(),
      species: s.optionalNullable(s.string()),
      source: s.optionalNullable(s.string()),
    },
    { additionalProperties: s.json() },
  );
