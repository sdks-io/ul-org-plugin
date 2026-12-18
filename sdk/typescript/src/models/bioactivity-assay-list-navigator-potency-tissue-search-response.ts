import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivityAssayListNavigatorPotencyTissueResponseSchema,
  type BioactivityAssayListNavigatorPotencyTissueResponse,
} from "./bioactivity-assay-list-navigator-potency-tissue-response.js";

/** Search result wrapper for the cipher-potency-tissue projection of bioactivity-by-assay-list. */
export type BioactivityAssayListNavigatorPotencyTissueSearchResponse = {
  /** Matching records */
  data?: BioactivityAssayListNavigatorPotencyTissueResponse[];
  /** Total number of matching records */
  total?: number;
  /** Suggested alternative search terms, empty when not applicable */
  suggestions?: string[];
  /** @default "cipher-potency-tissue" */
  projection?: "cipher-potency-tissue";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivityAssayListNavigatorPotencyTissueSearchResponseSchema: Schema<BioactivityAssayListNavigatorPotencyTissueSearchResponse> =
  s.object<BioactivityAssayListNavigatorPotencyTissueSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => bioactivityAssayListNavigatorPotencyTissueResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("cipher-potency-tissue"), "cipher-potency-tissue"),
    },
    { additionalProperties: s.json() },
  );
