import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  intakePredictionDetailResponseSchema,
  type IntakePredictionDetailResponse,
} from "./intake-prediction-detail-response.js";

/** Keyset page of exposure predictions */
export type IntakePredictionListResponse = {
  data?: IntakePredictionDetailResponse[];
  /** Number of records in this page */
  total?: number;
  suggestions?: string[];
  /** Effective page limit */
  limit?: number;
  /** Next cursor, or null on the last page */
  nextCursor?: string | null;
  /** @default "full" */
  projection?: "full";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const intakePredictionListResponseProperties: s.Shape<IntakePredictionListResponse> = {
  data: s.optional(s.array(s.lazy(() => intakePredictionDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
  projection: s.defaulted(s.literal("full"), "full"),
};

export const intakePredictionListResponseInternalSchema: Schema<IntakePredictionListResponse> =
  s.object<IntakePredictionListResponse>(intakePredictionListResponseProperties, {
    additionalProperties: s.json(),
  });

export const intakePredictionListResponseSchema: Schema<IntakePredictionListResponse> = s.lazySchema(() =>
  s.object<IntakePredictionListResponse>(
    {
      ...intakePredictionListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
