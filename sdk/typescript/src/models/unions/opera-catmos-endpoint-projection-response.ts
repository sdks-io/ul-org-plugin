import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  operaCatmosEndpointDetailResponseSchema,
  type OperaCatmosEndpointDetailResponse,
} from "../opera-catmos-endpoint-detail-response.js";
import {
  operaCatmosEndpointNavigatorResponseSchema,
  type OperaCatmosEndpointNavigatorResponse,
} from "../opera-catmos-endpoint-navigator-response.js";

/**
 * OperaCatmosEndpoint row returned by the by-cichem-id endpoints; the projection property selects
 * the variant.
 */
export type OperaCatmosEndpointProjectionResponse =
  | (OperaCatmosEndpointDetailResponse & { projection: "detail" })
  | (OperaCatmosEndpointNavigatorResponse & { projection: "cipher-catmos" });

export const operaCatmosEndpointProjectionResponseSchema: Schema<OperaCatmosEndpointProjectionResponse> =
  s.discriminatedUnion<OperaCatmosEndpointProjectionResponse>("projection", {
    detail: operaCatmosEndpointDetailResponseSchema,
    "cipher-catmos": operaCatmosEndpointNavigatorResponseSchema,
  });
