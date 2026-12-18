import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  functionCategoryDefinitionDetailResponseSchema,
  type FunctionCategoryDefinitionDetailResponse,
} from "./function-category-definition-detail-response.js";

/** Keyset page of function category definitions */
export type FunctionCategoryDefinitionListResponse = {
  data?: FunctionCategoryDefinitionDetailResponse[];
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

const functionCategoryDefinitionListResponseProperties: s.Shape<FunctionCategoryDefinitionListResponse> = {
  data: s.optional(s.array(s.lazy(() => functionCategoryDefinitionDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const functionCategoryDefinitionListResponseInternalSchema: Schema<FunctionCategoryDefinitionListResponse> =
  s.object<FunctionCategoryDefinitionListResponse>(functionCategoryDefinitionListResponseProperties, {
    additionalProperties: s.json(),
  });

export const functionCategoryDefinitionListResponseSchema: Schema<FunctionCategoryDefinitionListResponse> =
  s.lazySchema(() =>
    s.object<FunctionCategoryDefinitionListResponse>(
      {
        ...functionCategoryDefinitionListResponseProperties,
        limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
      },
      { additionalProperties: s.json() },
    ),
  );
