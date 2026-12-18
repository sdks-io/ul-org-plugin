import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivityAssayListNavigatorPotencyAssayListResponseSchema,
  type BioactivityAssayListNavigatorPotencyAssayListResponse,
} from "./bioactivity-assay-list-navigator-potency-assay-list-response.js";

/**
 * Search result wrapper for the cipher-potency-assay-list projection of bioactivity-by-assay-list.
 */
export type BioactivityAssayListNavigatorPotencyAssayListSearchResponse = {
  /** Matching records */
  data?: BioactivityAssayListNavigatorPotencyAssayListResponse[];
  /** Total number of matching records */
  total?: number;
  /** Suggested alternative search terms, empty when not applicable */
  suggestions?: string[];
  /** @default "cipher-potency-assay-list" */
  projection?: "cipher-potency-assay-list";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivityAssayListNavigatorPotencyAssayListSearchResponseSchema: Schema<BioactivityAssayListNavigatorPotencyAssayListSearchResponse> =
  s.object<BioactivityAssayListNavigatorPotencyAssayListSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => bioactivityAssayListNavigatorPotencyAssayListResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("cipher-potency-assay-list"), "cipher-potency-assay-list"),
    },
    { additionalProperties: s.json() },
  );
