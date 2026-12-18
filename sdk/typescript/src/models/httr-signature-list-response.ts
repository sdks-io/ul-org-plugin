import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  httrSignatureDetailResponseSchema,
  type HttrSignatureDetailResponse,
} from "./httr-signature-detail-response.js";

/** Keyset page of HTTR signature records */
export type HttrSignatureListResponse = {
  data?: HttrSignatureDetailResponse[];
  /** Number of records in this page */
  total?: number;
  suggestions?: string[];
  /** Effective page limit */
  limit?: number;
  /** Next cursor, or null on the last page */
  nextCursor?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const httrSignatureListResponseProperties: s.Shape<HttrSignatureListResponse> = {
  data: s.optional(s.array(s.lazy(() => httrSignatureDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const httrSignatureListResponseInternalSchema: Schema<HttrSignatureListResponse> =
  s.object<HttrSignatureListResponse>(httrSignatureListResponseProperties, {
    additionalProperties: s.json(),
  });

export const httrSignatureListResponseSchema: Schema<HttrSignatureListResponse> = s.lazySchema(() =>
  s.object<HttrSignatureListResponse>(
    {
      ...httrSignatureListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
