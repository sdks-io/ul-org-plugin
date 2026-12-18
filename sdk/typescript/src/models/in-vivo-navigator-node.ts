import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Hierarchical in vivo summary node for navigator visualization */
export type InVivoNavigatorNode = {
  /** Node label (Total, exposure route, or assay family) */
  labels?: string;
  /** Count of in vivo records at this hierarchy level */
  n?: number;
  /** Parent node label for hierarchical relationship (null for root) */
  parents?: string;
  /** Full hierarchical path identifier for unique node identification */
  ids?: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const inVivoNavigatorNodeSchema: Schema<InVivoNavigatorNode> = s.object<InVivoNavigatorNode>(
  {
    labels: s.optional(s.string()),
    n: s.optional(s.float64()),
    parents: s.optional(s.string()),
    ids: s.optional(s.string()),
  },
  { additionalProperties: s.json() },
);
