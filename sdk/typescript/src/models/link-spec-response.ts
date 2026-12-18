import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** A single active UI link specification. */
export type LinkSpecResponse = {
  /** Unique key used by the frontend to resolve link behavior. */
  linkKey?: string;
  /** Type of link: FIXED_URL or ATTRIBUTE_TEMPLATE. */
  linkType?: string;
  /** Static URL used when linkType is FIXED_URL. */
  fixedUrl?: string;
  /** URL template with a placeholder used when linkType is ATTRIBUTE_TEMPLATE. */
  urlTemplate?: string;
  /** Name of the attribute from the current UI data object substituted into the urlTemplate. */
  replacementAttributeName?: string;
  /** Human-readable description of what this link does. */
  description?: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const linkSpecResponseSchema: Schema<LinkSpecResponse> = s.object<LinkSpecResponse>(
  {
    linkKey: s.optional(s.string()),
    linkType: s.optional(s.string()),
    fixedUrl: s.optional(s.string()),
    urlTemplate: s.optional(s.string()),
    replacementAttributeName: s.optional(s.string()),
    description: s.optional(s.string()),
  },
  { additionalProperties: s.json() },
);
