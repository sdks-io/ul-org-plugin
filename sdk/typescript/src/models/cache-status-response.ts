import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { statusSchema, type Status } from "./status.js";

/** Status summary for an exposure cache */
export type CacheStatusResponse = {
  /** Cache bean name */
  cacheName?: string;
  /** Current cache status */
  status?: Status;
  /** Timestamp of the last successful refresh */
  lastRefreshed?: Date;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const cacheStatusResponseSchema: Schema<CacheStatusResponse> = s.object<CacheStatusResponse>(
  {
    cacheName: s.optional(s.string()),
    status: s.optional(s.lazy(() => statusSchema)),
    lastRefreshed: s.optional(s.dateTime()),
  },
  { additionalProperties: s.json() },
);
