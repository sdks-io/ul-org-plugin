import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const OperaCerappComparaEndpointProjection = {
  Detail: "detail",
  CipherCompara: "cipher-compara",
} as const;
export type OperaCerappComparaEndpointProjection =
  | (typeof OperaCerappComparaEndpointProjection)[keyof typeof OperaCerappComparaEndpointProjection]
  | (string & {});

export const operaCerappComparaEndpointProjectionSchema: EnumSchema<OperaCerappComparaEndpointProjection> =
  s.enumOf<OperaCerappComparaEndpointProjection>(OperaCerappComparaEndpointProjection);
