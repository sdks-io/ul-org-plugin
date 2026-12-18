import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  assayAnnotationSummaryResponseSchema,
  type AssayAnnotationSummaryResponse,
} from "./assay-annotation-summary-response.js";

/** Keyset page of AssayAnnotations records */
export type AssayAnnotationListResponse = {
  data?: AssayAnnotationSummaryResponse[];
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

const assayAnnotationListResponseProperties: s.Shape<AssayAnnotationListResponse> = {
  data: s.optional(s.array(s.lazy(() => assayAnnotationSummaryResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const assayAnnotationListResponseInternalSchema: Schema<AssayAnnotationListResponse> =
  s.object<AssayAnnotationListResponse>(assayAnnotationListResponseProperties, {
    additionalProperties: s.json(),
  });

export const assayAnnotationListResponseSchema: Schema<AssayAnnotationListResponse> = s.lazySchema(() =>
  s.object<AssayAnnotationListResponse>(
    {
      ...assayAnnotationListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
