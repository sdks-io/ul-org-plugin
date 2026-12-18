import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Hierarchical assessment summary node for navigator visualization */
export type AssessmentNavigatorNode = {
  /** Node label (Total, exposure route, or assessment value type) */
  labels?: string;
  /** Count of assessment records at this hierarchy level */
  n?: number;
  /** Parent node label for hierarchical relationship (null for root) */
  parents?: string;
  /** Full hierarchical path identifier for unique node identification */
  ids?: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const assessmentNavigatorNodeSchema: Schema<AssessmentNavigatorNode> =
  s.object<AssessmentNavigatorNode>(
    {
      labels: s.optional(s.string()),
      n: s.optional(s.float64()),
      parents: s.optional(s.string()),
      ids: s.optional(s.string()),
    },
    { additionalProperties: s.json() },
  );
