import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  mcRepresentativeSampleResponseSchema,
  type McRepresentativeSampleResponse,
} from "./mc-representative-sample-response.js";

/** Keyset page of McRepresentativeSample records */
export type McRepresentativeSampleListResponse = {
  data?: McRepresentativeSampleResponse[];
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

const mcRepresentativeSampleListResponseProperties: s.Shape<McRepresentativeSampleListResponse> = {
  data: s.optional(s.array(s.lazy(() => mcRepresentativeSampleResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const mcRepresentativeSampleListResponseInternalSchema: Schema<McRepresentativeSampleListResponse> =
  s.object<McRepresentativeSampleListResponse>(mcRepresentativeSampleListResponseProperties, {
    additionalProperties: s.json(),
  });

export const mcRepresentativeSampleListResponseSchema: Schema<McRepresentativeSampleListResponse> =
  s.lazySchema(() =>
    s.object<McRepresentativeSampleListResponse>(
      {
        ...mcRepresentativeSampleListResponseProperties,
        limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
      },
      { additionalProperties: s.json() },
    ),
  );
