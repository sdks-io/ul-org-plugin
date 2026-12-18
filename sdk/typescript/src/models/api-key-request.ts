import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Request body for asking for an API key. */
export type ApiKeyRequest = {
  /**
   * Contact email address. Only one request is accepted per email address. Maximum 100 characters.
   */
  email?: string;
  /** Requester name. Maximum 100 characters. */
  name?: string;
  /** Requester organization. Maximum 100 characters. */
  organization?: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const apiKeyRequestSchema: Schema<ApiKeyRequest> = s.object<ApiKeyRequest>(
  {
    email: s.optional(s.string()),
    name: s.optional(s.string()),
    organization: s.optional(s.string()),
  },
  { additionalProperties: s.json() },
);
