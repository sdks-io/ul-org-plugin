import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  predictedEmissionDetailResponseSchema,
  type PredictedEmissionDetailResponse,
} from "./predicted-emission-detail-response.js";

/** Keyset page of predicted emission records */
export type PredictedEmissionListResponse = {
  data?: PredictedEmissionDetailResponse[];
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

const predictedEmissionListResponseProperties: s.Shape<PredictedEmissionListResponse> = {
  data: s.optional(s.array(s.lazy(() => predictedEmissionDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const predictedEmissionListResponseInternalSchema: Schema<PredictedEmissionListResponse> =
  s.object<PredictedEmissionListResponse>(predictedEmissionListResponseProperties, {
    additionalProperties: s.json(),
  });

export const predictedEmissionListResponseSchema: Schema<PredictedEmissionListResponse> = s.lazySchema(() =>
  s.object<PredictedEmissionListResponse>(
    {
      ...predictedEmissionListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
