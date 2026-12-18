import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const HttrSignatureProjection = {
  Detail: "detail",
  CipherHttrSignature: "cipher-httr-signature",
} as const;
export type HttrSignatureProjection =
  | (typeof HttrSignatureProjection)[keyof typeof HttrSignatureProjection]
  | (string & {});

export const httrSignatureProjectionSchema: EnumSchema<HttrSignatureProjection> =
  s.enumOf<HttrSignatureProjection>(HttrSignatureProjection);
