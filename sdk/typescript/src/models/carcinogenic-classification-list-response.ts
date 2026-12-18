import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  carcinogenicClassificationResponseSchema,
  type CarcinogenicClassificationResponse,
} from "./carcinogenic-classification-response.js";

/** Keyset page of carcinogenic classification records */
export type CarcinogenicClassificationListResponse = {
  data?: CarcinogenicClassificationResponse[];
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

const carcinogenicClassificationListResponseProperties: s.Shape<CarcinogenicClassificationListResponse> = {
  data: s.optional(s.array(s.lazy(() => carcinogenicClassificationResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const carcinogenicClassificationListResponseInternalSchema: Schema<CarcinogenicClassificationListResponse> =
  s.object<CarcinogenicClassificationListResponse>(carcinogenicClassificationListResponseProperties, {
    additionalProperties: s.json(),
  });

export const carcinogenicClassificationListResponseSchema: Schema<CarcinogenicClassificationListResponse> =
  s.lazySchema(() =>
    s.object<CarcinogenicClassificationListResponse>(
      {
        ...carcinogenicClassificationListResponseProperties,
        limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
      },
      { additionalProperties: s.json() },
    ),
  );
