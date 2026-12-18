import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { inVivoNavigatorNodeSchema, type InVivoNavigatorNode } from "./in-vivo-navigator-node.js";

/** Search response wrapper for in vivo navigator executive summary */
export type InVivoNavigatorSearchResponse = {
  /** Hierarchical summary nodes */
  data?: InVivoNavigatorNode[];
  /** Total number of nodes in hierarchy */
  total?: number;
  /** Suggestions for alternative queries (empty for valid results) */
  suggestions?: string[];
  /** @default "cipher-exec-summary" */
  projection?: "cipher-exec-summary";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const inVivoNavigatorSearchResponseSchema: Schema<InVivoNavigatorSearchResponse> =
  s.object<InVivoNavigatorSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => inVivoNavigatorNodeSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("cipher-exec-summary"), "cipher-exec-summary"),
    },
    { additionalProperties: s.json() },
  );
