import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** A single UI help content record. */
export type HelpContentResponse = {
  /** Primary key for the help content record. */
  id: number;
  /** Unique key used by the frontend to resolve help content. */
  lookupKey?: string | null;
  /** Display type of the help content: tooltip or panel. */
  displayType?: string | null;
  /** Title of the help content. Required for panel type; optional for tooltip. */
  title?: string | null;
  /** Source of the content: static (markdown_text) or attribute (content_attribute). */
  contentSource?: string | null;
  /** Static Markdown content when contentSource is static. */
  markdownText?: string | null;
  /** Attribute name from the current UI data object when contentSource is attribute. */
  contentAttribute?: string | null;
  /** Timestamp of the last update. */
  updateDate?: Date | null;
  /** User or process that last updated the record. */
  updateBy?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const helpContentResponseSchema: Schema<HelpContentResponse> = s.object<HelpContentResponse>(
  {
    id: s.int(),
    lookupKey: s.optionalNullable(s.string()),
    displayType: s.optionalNullable(s.string()),
    title: s.optionalNullable(s.string()),
    contentSource: s.optionalNullable(s.string()),
    markdownText: s.optionalNullable(s.string()),
    contentAttribute: s.optionalNullable(s.string()),
    updateDate: s.optionalNullable(s.dateTime()),
    updateBy: s.optionalNullable(s.string()),
  },
  { additionalProperties: s.json() },
);
