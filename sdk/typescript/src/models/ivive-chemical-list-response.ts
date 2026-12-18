import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  iviveChemicalDetailResponseSchema,
  type IviveChemicalDetailResponse,
} from "./ivive-chemical-detail-response.js";

/** Keyset page of IVIVE chemical property records */
export type IviveChemicalListResponse = {
  data?: IviveChemicalDetailResponse[];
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

const iviveChemicalListResponseProperties: s.Shape<IviveChemicalListResponse> = {
  data: s.optional(s.array(s.lazy(() => iviveChemicalDetailResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const iviveChemicalListResponseInternalSchema: Schema<IviveChemicalListResponse> =
  s.object<IviveChemicalListResponse>(iviveChemicalListResponseProperties, {
    additionalProperties: s.json(),
  });

export const iviveChemicalListResponseSchema: Schema<IviveChemicalListResponse> = s.lazySchema(() =>
  s.object<IviveChemicalListResponse>(
    {
      ...iviveChemicalListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
