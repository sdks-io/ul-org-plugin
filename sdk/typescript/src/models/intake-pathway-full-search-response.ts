import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  intakePathwayFullResponseSchema,
  type IntakePathwayFullResponse,
} from "./intake-pathway-full-response.js";

/** Search response wrapper for Exposure Pathways */
export type IntakePathwayFullSearchResponse = {
  /** Exposure pathway results */
  data?: IntakePathwayFullResponse[];
  /** Total number of results */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const intakePathwayFullSearchResponseSchema: Schema<IntakePathwayFullSearchResponse> =
  s.object<IntakePathwayFullSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => intakePathwayFullResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
