import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  intakePathwayFullResponseSchema,
  type IntakePathwayFullResponse,
} from "./intake-pathway-full-response.js";

/** Keyset page of exposure pathways records */
export type IntakePathwayListResponse = {
  data?: IntakePathwayFullResponse[];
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

const intakePathwayListResponseProperties: s.Shape<IntakePathwayListResponse> = {
  data: s.optional(s.array(s.lazy(() => intakePathwayFullResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const intakePathwayListResponseInternalSchema: Schema<IntakePathwayListResponse> =
  s.object<IntakePathwayListResponse>(intakePathwayListResponseProperties, {
    additionalProperties: s.json(),
  });

export const intakePathwayListResponseSchema: Schema<IntakePathwayListResponse> = s.lazySchema(() =>
  s.object<IntakePathwayListResponse>(
    {
      ...intakePathwayListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
