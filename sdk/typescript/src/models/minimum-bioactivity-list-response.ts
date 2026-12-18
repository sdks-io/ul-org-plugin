import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  minimumBioactivityResponseSchema,
  type MinimumBioactivityResponse,
} from "./minimum-bioactivity-response.js";

/** Keyset page of MinimumBioactivity records */
export type MinimumBioactivityListResponse = {
  data?: MinimumBioactivityResponse[];
  /** Number of records in this page */
  total?: number;
  suggestions?: string[];
  /** Effective page limit */
  limit?: number;
  /** Next cursor, or null on the last page */
  nextCursor?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const minimumBioactivityListResponseProperties: s.Shape<MinimumBioactivityListResponse> = {
  data: s.optional(s.array(s.lazy(() => minimumBioactivityResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const minimumBioactivityListResponseInternalSchema: Schema<MinimumBioactivityListResponse> =
  s.object<MinimumBioactivityListResponse>(minimumBioactivityListResponseProperties, {
    additionalProperties: s.json(),
  });

export const minimumBioactivityListResponseSchema: Schema<MinimumBioactivityListResponse> = s.lazySchema(() =>
  s.object<MinimumBioactivityListResponse>(
    {
      ...minimumBioactivityListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
