import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** HTTR signature celltype response */
export type HttrSignatureCelltypeResponse = {
  cellType?: string;
  trtCond?: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const httrSignatureCelltypeResponseSchema: Schema<HttrSignatureCelltypeResponse> =
  s.object<HttrSignatureCelltypeResponse>(
    {
      cellType: s.optional(s.string()),
      trtCond: s.optional(s.string()),
    },
    { additionalProperties: s.json() },
  );
