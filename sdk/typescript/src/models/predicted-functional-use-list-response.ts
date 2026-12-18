import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  predictedFunctionalUseResponseSchema,
  type PredictedFunctionalUseResponse,
} from "./predicted-functional-use-response.js";

/** Keyset page of predicted functional use records */
export type PredictedFunctionalUseListResponse = {
  data?: PredictedFunctionalUseResponse[];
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

const predictedFunctionalUseListResponseProperties: s.Shape<PredictedFunctionalUseListResponse> = {
  data: s.optional(s.array(s.lazy(() => predictedFunctionalUseResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const predictedFunctionalUseListResponseInternalSchema: Schema<PredictedFunctionalUseListResponse> =
  s.object<PredictedFunctionalUseListResponse>(predictedFunctionalUseListResponseProperties, {
    additionalProperties: s.json(),
  });

export const predictedFunctionalUseListResponseSchema: Schema<PredictedFunctionalUseListResponse> =
  s.lazySchema(() =>
    s.object<PredictedFunctionalUseListResponse>(
      {
        ...predictedFunctionalUseListResponseProperties,
        limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
      },
      { additionalProperties: s.json() },
    ),
  );
