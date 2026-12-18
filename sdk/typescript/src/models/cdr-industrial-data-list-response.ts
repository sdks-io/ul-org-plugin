import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  cdrIndustrialDataResponseSchema,
  type CdrIndustrialDataResponse,
} from "./cdr-industrial-data-response.js";

/** Keyset page of CDR industrial data records */
export type CdrIndustrialDataListResponse = {
  data?: CdrIndustrialDataResponse[];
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

const cdrIndustrialDataListResponseProperties: s.Shape<CdrIndustrialDataListResponse> = {
  data: s.optional(s.array(s.lazy(() => cdrIndustrialDataResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const cdrIndustrialDataListResponseInternalSchema: Schema<CdrIndustrialDataListResponse> =
  s.object<CdrIndustrialDataListResponse>(cdrIndustrialDataListResponseProperties, {
    additionalProperties: s.json(),
  });

export const cdrIndustrialDataListResponseSchema: Schema<CdrIndustrialDataListResponse> = s.lazySchema(() =>
  s.object<CdrIndustrialDataListResponse>(
    {
      ...cdrIndustrialDataListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
