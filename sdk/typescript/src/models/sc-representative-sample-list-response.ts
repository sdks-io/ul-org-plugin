import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  scRepresentativeSampleResponseSchema,
  type ScRepresentativeSampleResponse,
} from "./sc-representative-sample-response.js";

/** Keyset page of ScRepresentativeSample records */
export type ScRepresentativeSampleListResponse = {
  data?: ScRepresentativeSampleResponse[];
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

const scRepresentativeSampleListResponseProperties: s.Shape<ScRepresentativeSampleListResponse> = {
  data: s.optional(s.array(s.lazy(() => scRepresentativeSampleResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const scRepresentativeSampleListResponseInternalSchema: Schema<ScRepresentativeSampleListResponse> =
  s.object<ScRepresentativeSampleListResponse>(scRepresentativeSampleListResponseProperties, {
    additionalProperties: s.json(),
  });

export const scRepresentativeSampleListResponseSchema: Schema<ScRepresentativeSampleListResponse> =
  s.lazySchema(() =>
    s.object<ScRepresentativeSampleListResponse>(
      {
        ...scRepresentativeSampleListResponseProperties,
        limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
      },
      { additionalProperties: s.json() },
    ),
  );
