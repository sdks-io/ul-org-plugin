import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const IviveChemicalProjection = {
  Detail: "detail",
  CipherIviveChemicals: "cipher-ivive-chemicals",
} as const;
export type IviveChemicalProjection =
  | (typeof IviveChemicalProjection)[keyof typeof IviveChemicalProjection]
  | (string & {});

export const iviveChemicalProjectionSchema: EnumSchema<IviveChemicalProjection> =
  s.enumOf<IviveChemicalProjection>(IviveChemicalProjection);
