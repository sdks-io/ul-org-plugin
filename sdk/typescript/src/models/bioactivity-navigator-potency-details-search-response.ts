import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivityNavigatorPotencyDetailsResponseSchema,
  type BioactivityNavigatorPotencyDetailsResponse,
} from "./bioactivity-navigator-potency-details-response.js";

/** Search result wrapper for the cipher-potency-details projection of bioactivity. */
export type BioactivityNavigatorPotencyDetailsSearchResponse = {
  /** Matching records */
  data?: BioactivityNavigatorPotencyDetailsResponse[];
  /** Total number of matching records */
  total?: number;
  /** Suggested alternative search terms, empty when not applicable */
  suggestions?: string[];
  /** @default "cipher-potency-details" */
  projection?: "cipher-potency-details";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivityNavigatorPotencyDetailsSearchResponseSchema: Schema<BioactivityNavigatorPotencyDetailsSearchResponse> =
  s.object<BioactivityNavigatorPotencyDetailsSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => bioactivityNavigatorPotencyDetailsResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("cipher-potency-details"), "cipher-potency-details"),
    },
    { additionalProperties: s.json() },
  );
