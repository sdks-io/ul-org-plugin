import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivityAssayListResponseSchema,
  type BioactivityAssayListResponse,
} from "./bioactivity-assay-list-response.js";

/** Keyset page of BioactivityAssayList records */
export type BioactivityAssayListListResponse = {
  data?: BioactivityAssayListResponse[];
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

const bioactivityAssayListListResponseProperties: s.Shape<BioactivityAssayListListResponse> = {
  data: s.optional(s.array(s.lazy(() => bioactivityAssayListResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const bioactivityAssayListListResponseInternalSchema: Schema<BioactivityAssayListListResponse> =
  s.object<BioactivityAssayListListResponse>(bioactivityAssayListListResponseProperties, {
    additionalProperties: s.json(),
  });

export const bioactivityAssayListListResponseSchema: Schema<BioactivityAssayListListResponse> = s.lazySchema(
  () =>
    s.object<BioactivityAssayListListResponse>(
      {
        ...bioactivityAssayListListResponseProperties,
        limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
      },
      { additionalProperties: s.json() },
    ),
);
