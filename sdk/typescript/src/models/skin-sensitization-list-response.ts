import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  skinSensitizationSummaryResponseSchema,
  type SkinSensitizationSummaryResponse,
} from "./skin-sensitization-summary-response.js";

/** Keyset page of skin sensitization records */
export type SkinSensitizationListResponse = {
  data?: SkinSensitizationSummaryResponse[];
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

const skinSensitizationListResponseProperties: s.Shape<SkinSensitizationListResponse> = {
  data: s.optional(s.array(s.lazy(() => skinSensitizationSummaryResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const skinSensitizationListResponseInternalSchema: Schema<SkinSensitizationListResponse> =
  s.object<SkinSensitizationListResponse>(skinSensitizationListResponseProperties, {
    additionalProperties: s.json(),
  });

export const skinSensitizationListResponseSchema: Schema<SkinSensitizationListResponse> = s.lazySchema(() =>
  s.object<SkinSensitizationListResponse>(
    {
      ...skinSensitizationListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
