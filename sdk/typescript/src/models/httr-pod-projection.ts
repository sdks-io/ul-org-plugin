import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const HttrPodProjection = {
  Detail: "detail",
  CipherHttrPod: "cipher-httr-pod",
} as const;
export type HttrPodProjection = (typeof HttrPodProjection)[keyof typeof HttrPodProjection] | (string & {});

export const httrPodProjectionSchema: EnumSchema<HttrPodProjection> =
  s.enumOf<HttrPodProjection>(HttrPodProjection);
