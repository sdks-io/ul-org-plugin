import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  operaCatmosEndpointDetailResponseSchema,
  type OperaCatmosEndpointDetailResponse,
} from "./opera-catmos-endpoint-detail-response.js";

/** Keyset page of OperaCatmosEndpoint records */
export type OperaCatmosEndpointListResponse = {
  data?: OperaCatmosEndpointDetailResponse[];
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

const operaCatmosEndpointListResponseProperties: s.Shape<OperaCatmosEndpointListResponse> = {
  data: s.optional(s.array(s.lazy(() => operaCatmosEndpointDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const operaCatmosEndpointListResponseInternalSchema: Schema<OperaCatmosEndpointListResponse> =
  s.object<OperaCatmosEndpointListResponse>(operaCatmosEndpointListResponseProperties, {
    additionalProperties: s.json(),
  });

export const operaCatmosEndpointListResponseSchema: Schema<OperaCatmosEndpointListResponse> = s.lazySchema(
  () =>
    s.object<OperaCatmosEndpointListResponse>(
      {
        ...operaCatmosEndpointListResponseProperties,
        limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
      },
      { additionalProperties: s.json() },
    ),
);
