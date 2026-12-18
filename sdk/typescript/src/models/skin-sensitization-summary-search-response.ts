import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  skinSensitizationSummaryResponseSchema,
  type SkinSensitizationSummaryResponse,
} from "./skin-sensitization-summary-response.js";

/** Search response wrapper for skin sensitization summary projection */
export type SkinSensitizationSummarySearchResponse = {
  /** Skin sensitization summary records */
  data?: SkinSensitizationSummaryResponse[];
  /** Total number of matching records */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const skinSensitizationSummarySearchResponseSchema: Schema<SkinSensitizationSummarySearchResponse> =
  s.object<SkinSensitizationSummarySearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => skinSensitizationSummaryResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
