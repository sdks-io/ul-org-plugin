import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const ImageType = {
  Png: "png",
  Svg: "svg",
} as const;
export type ImageType = (typeof ImageType)[keyof typeof ImageType] | (string & {});

export const imageTypeSchema: EnumSchema<ImageType> = s.enumOf<ImageType>(ImageType);
