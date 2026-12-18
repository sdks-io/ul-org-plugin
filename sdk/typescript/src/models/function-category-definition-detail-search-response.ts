import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  functionCategoryDefinitionDetailResponseSchema,
  type FunctionCategoryDefinitionDetailResponse,
} from "./function-category-definition-detail-response.js";

/** Function category definition search results */
export type FunctionCategoryDefinitionDetailSearchResponse = {
  /** List of function category definition records */
  data?: FunctionCategoryDefinitionDetailResponse[];
  /** Total count of matching records */
  total?: number;
  /** Search suggestions (currently empty) */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const functionCategoryDefinitionDetailSearchResponseSchema: Schema<FunctionCategoryDefinitionDetailSearchResponse> =
  s.object<FunctionCategoryDefinitionDetailSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => functionCategoryDefinitionDetailResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
