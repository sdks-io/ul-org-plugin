import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  httrSignatureDetailResponseSchema,
  type HttrSignatureDetailResponse,
} from "../httr-signature-detail-response.js";
import {
  httrSignatureNavigatorWrapperResponseSchema,
  type HttrSignatureNavigatorWrapperResponse,
} from "../httr-signature-navigator-wrapper-response.js";

/**
 * HttrSignature item returned by the by-cichem-id endpoints; the projection property selects the
 * variant.
 */
export type HttrSignatureProjectionResponse =
  | (HttrSignatureDetailResponse & { projection: "detail" })
  | (HttrSignatureNavigatorWrapperResponse & { projection: "cipher-httr-signature" });

export const httrSignatureProjectionResponseSchema: Schema<HttrSignatureProjectionResponse> =
  s.discriminatedUnion<HttrSignatureProjectionResponse>("projection", {
    detail: httrSignatureDetailResponseSchema,
    "cipher-httr-signature": httrSignatureNavigatorWrapperResponseSchema,
  });
