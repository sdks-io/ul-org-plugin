import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { emissionDetailResponseSchema, type EmissionDetailResponse } from "./emission-detail-response.js";

/** Keyset page of emission records */
export type EmissionListResponse = {
  data?: EmissionDetailResponse[];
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

const emissionListResponseProperties: s.Shape<EmissionListResponse> = {
  data: s.optional(s.array(s.lazy(() => emissionDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const emissionListResponseInternalSchema: Schema<EmissionListResponse> =
  s.object<EmissionListResponse>(emissionListResponseProperties, { additionalProperties: s.json() });

export const emissionListResponseSchema: Schema<EmissionListResponse> = s.lazySchema(() =>
  s.object<EmissionListResponse>(
    {
      ...emissionListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
