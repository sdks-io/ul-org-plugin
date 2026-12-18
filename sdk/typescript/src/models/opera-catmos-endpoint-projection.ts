import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const OperaCatmosEndpointProjection = {
  Detail: "detail",
  CipherCatmos: "cipher-catmos",
} as const;
export type OperaCatmosEndpointProjection =
  | (typeof OperaCatmosEndpointProjection)[keyof typeof OperaCatmosEndpointProjection]
  | (string & {});

export const operaCatmosEndpointProjectionSchema: EnumSchema<OperaCatmosEndpointProjection> =
  s.enumOf<OperaCatmosEndpointProjection>(OperaCatmosEndpointProjection);
