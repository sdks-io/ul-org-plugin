import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  pucDefinitionDetailResponseSchema,
  type PucDefinitionDetailResponse,
} from "./puc-definition-detail-response.js";

/** Keyset page of PUC definitions */
export type PucDefinitionListResponse = {
  data?: PucDefinitionDetailResponse[];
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

const pucDefinitionListResponseProperties: s.Shape<PucDefinitionListResponse> = {
  data: s.optional(s.array(s.lazy(() => pucDefinitionDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const pucDefinitionListResponseInternalSchema: Schema<PucDefinitionListResponse> =
  s.object<PucDefinitionListResponse>(pucDefinitionListResponseProperties, {
    additionalProperties: s.json(),
  });

export const pucDefinitionListResponseSchema: Schema<PucDefinitionListResponse> = s.lazySchema(() =>
  s.object<PucDefinitionListResponse>(
    {
      ...pucDefinitionListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
