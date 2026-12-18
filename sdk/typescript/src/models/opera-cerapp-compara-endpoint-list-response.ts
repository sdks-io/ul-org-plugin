import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  operaCerappComparaEndpointDetailResponseSchema,
  type OperaCerappComparaEndpointDetailResponse,
} from "./opera-cerapp-compara-endpoint-detail-response.js";

/** Keyset page of OperaCerappComparaEndpoint records */
export type OperaCerappComparaEndpointListResponse = {
  data?: OperaCerappComparaEndpointDetailResponse[];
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

const operaCerappComparaEndpointListResponseProperties: s.Shape<OperaCerappComparaEndpointListResponse> = {
  data: s.optional(s.array(s.lazy(() => operaCerappComparaEndpointDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const operaCerappComparaEndpointListResponseInternalSchema: Schema<OperaCerappComparaEndpointListResponse> =
  s.object<OperaCerappComparaEndpointListResponse>(operaCerappComparaEndpointListResponseProperties, {
    additionalProperties: s.json(),
  });

export const operaCerappComparaEndpointListResponseSchema: Schema<OperaCerappComparaEndpointListResponse> =
  s.lazySchema(() =>
    s.object<OperaCerappComparaEndpointListResponse>(
      {
        ...operaCerappComparaEndpointListResponseProperties,
        limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
      },
      { additionalProperties: s.json() },
    ),
  );
