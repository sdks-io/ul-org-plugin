import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const HtppPodProjection = {
  Detail: "detail",
  CipherPod: "cipher-pod",
} as const;
export type HtppPodProjection = (typeof HtppPodProjection)[keyof typeof HtppPodProjection] | (string & {});

export const htppPodProjectionSchema: EnumSchema<HtppPodProjection> =
  s.enumOf<HtppPodProjection>(HtppPodProjection);
