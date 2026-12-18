import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  toxcastArPathwayModelDetailResponseSchema,
  type ToxcastArPathwayModelDetailResponse,
} from "./toxcast-ar-pathway-model-detail-response.js";

/** Keyset page of ToxcastArPathwayModel records */
export type ToxcastArPathwayModelListResponse = {
  data?: ToxcastArPathwayModelDetailResponse[];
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

const toxcastArPathwayModelListResponseProperties: s.Shape<ToxcastArPathwayModelListResponse> = {
  data: s.optional(s.array(s.lazy(() => toxcastArPathwayModelDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const toxcastArPathwayModelListResponseInternalSchema: Schema<ToxcastArPathwayModelListResponse> =
  s.object<ToxcastArPathwayModelListResponse>(toxcastArPathwayModelListResponseProperties, {
    additionalProperties: s.json(),
  });

export const toxcastArPathwayModelListResponseSchema: Schema<ToxcastArPathwayModelListResponse> =
  s.lazySchema(() =>
    s.object<ToxcastArPathwayModelListResponse>(
      {
        ...toxcastArPathwayModelListResponseProperties,
        limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
      },
      { additionalProperties: s.json() },
    ),
  );
