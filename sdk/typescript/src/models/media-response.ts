import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Media response containing harmonized medium information */
export type MediaResponse = {
  /** Harmonized medium name */
  harmonizedMedium?: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const mediaResponseSchema: Schema<MediaResponse> = s.object<MediaResponse>(
  {
    harmonizedMedium: s.optional(s.string()),
  },
  { additionalProperties: s.json() },
);
