import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { assessmentNavigatorNodeSchema, type AssessmentNavigatorNode } from "./assessment-navigator-node.js";

/** Search response wrapper for assessment navigator executive summary */
export type AssessmentNavigatorSearchResponse = {
  /** Hierarchical summary nodes */
  data?: AssessmentNavigatorNode[];
  /** Total number of nodes in hierarchy */
  total?: number;
  /** Suggestions for alternative queries (empty for valid results) */
  suggestions?: string[];
  /** @default "cipher-exec-summary" */
  projection?: "cipher-exec-summary";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const assessmentNavigatorSearchResponseSchema: Schema<AssessmentNavigatorSearchResponse> =
  s.object<AssessmentNavigatorSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => assessmentNavigatorNodeSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("cipher-exec-summary"), "cipher-exec-summary"),
    },
    { additionalProperties: s.json() },
  );
