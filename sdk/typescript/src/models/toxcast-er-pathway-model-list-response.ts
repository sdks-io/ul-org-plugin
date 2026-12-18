import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  toxcastErPathwayModelDetailResponseSchema,
  type ToxcastErPathwayModelDetailResponse,
} from "./toxcast-er-pathway-model-detail-response.js";

/** Keyset page of ToxcastErPathwayModel records */
export type ToxcastErPathwayModelListResponse = {
  data?: ToxcastErPathwayModelDetailResponse[];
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

const toxcastErPathwayModelListResponseProperties: s.Shape<ToxcastErPathwayModelListResponse> = {
  data: s.optional(s.array(s.lazy(() => toxcastErPathwayModelDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const toxcastErPathwayModelListResponseInternalSchema: Schema<ToxcastErPathwayModelListResponse> =
  s.object<ToxcastErPathwayModelListResponse>(toxcastErPathwayModelListResponseProperties, {
    additionalProperties: s.json(),
  });

export const toxcastErPathwayModelListResponseSchema: Schema<ToxcastErPathwayModelListResponse> =
  s.lazySchema(() =>
    s.object<ToxcastErPathwayModelListResponse>(
      {
        ...toxcastErPathwayModelListResponseProperties,
        limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
      },
      { additionalProperties: s.json() },
    ),
  );
