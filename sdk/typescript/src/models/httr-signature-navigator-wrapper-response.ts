import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  httrSignatureCelltypeResponseSchema,
  type HttrSignatureCelltypeResponse,
} from "./httr-signature-celltype-response.js";
import {
  httrSignatureNavigatorResponseSchema,
  type HttrSignatureNavigatorResponse,
} from "./httr-signature-navigator-response.js";

/** HTTR signature navigator wrapper response with signatures and celltype data */
export type HttrSignatureNavigatorWrapperResponse = {
  /** List of signature records */
  signatures?: HttrSignatureNavigatorResponse[];
  /** List of cell type and treatment condition combinations */
  celltype?: HttrSignatureCelltypeResponse[];
  /** @default "cipher-httr-signature" */
  projection?: "cipher-httr-signature";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const httrSignatureNavigatorWrapperResponseSchema: Schema<HttrSignatureNavigatorWrapperResponse> =
  s.object<HttrSignatureNavigatorWrapperResponse>(
    {
      signatures: s.optional(s.array(s.lazy(() => httrSignatureNavigatorResponseSchema))),
      celltype: s.optional(s.array(s.lazy(() => httrSignatureCelltypeResponseSchema))),
      projection: s.defaulted(s.literal("cipher-httr-signature"), "cipher-httr-signature"),
    },
    { additionalProperties: s.json() },
  );
