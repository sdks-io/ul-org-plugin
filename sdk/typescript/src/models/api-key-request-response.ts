import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Confirmation that an API key request was recorded. The key itself is never returned. */
export type ApiKeyRequestResponse = {
  /** Status of the request. */
  status?: string;
  /** Human-readable next step. */
  message?: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const apiKeyRequestResponseSchema: Schema<ApiKeyRequestResponse> = s.object<ApiKeyRequestResponse>(
  {
    status: s.optional(s.string()),
    message: s.optional(s.string()),
  },
  { additionalProperties: s.json() },
);
