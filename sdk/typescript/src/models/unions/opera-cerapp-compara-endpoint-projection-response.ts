import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  operaCerappComparaEndpointDetailResponseSchema,
  type OperaCerappComparaEndpointDetailResponse,
} from "../opera-cerapp-compara-endpoint-detail-response.js";
import {
  operaCerappComparaEndpointNavigatorResponseSchema,
  type OperaCerappComparaEndpointNavigatorResponse,
} from "../opera-cerapp-compara-endpoint-navigator-response.js";

/**
 * OperaCerappComparaEndpoint row returned by the by-cichem-id endpoints; the projection property
 * selects the variant.
 */
export type OperaCerappComparaEndpointProjectionResponse =
  | (OperaCerappComparaEndpointDetailResponse & { projection: "detail" })
  | (OperaCerappComparaEndpointNavigatorResponse & { projection: "cipher-compara" });

export const operaCerappComparaEndpointProjectionResponseSchema: Schema<OperaCerappComparaEndpointProjectionResponse> =
  s.discriminatedUnion<OperaCerappComparaEndpointProjectionResponse>("projection", {
    detail: operaCerappComparaEndpointDetailResponseSchema,
    "cipher-compara": operaCerappComparaEndpointNavigatorResponseSchema,
  });
