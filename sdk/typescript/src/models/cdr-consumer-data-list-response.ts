import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { cdrConsumerDataResponseSchema, type CdrConsumerDataResponse } from "./cdr-consumer-data-response.js";

/** Keyset page of CDR consumer data records */
export type CdrConsumerDataListResponse = {
  data?: CdrConsumerDataResponse[];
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

const cdrConsumerDataListResponseProperties: s.Shape<CdrConsumerDataListResponse> = {
  data: s.optional(s.array(s.lazy(() => cdrConsumerDataResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const cdrConsumerDataListResponseInternalSchema: Schema<CdrConsumerDataListResponse> =
  s.object<CdrConsumerDataListResponse>(cdrConsumerDataListResponseProperties, {
    additionalProperties: s.json(),
  });

export const cdrConsumerDataListResponseSchema: Schema<CdrConsumerDataListResponse> = s.lazySchema(() =>
  s.object<CdrConsumerDataListResponse>(
    {
      ...cdrConsumerDataListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
