import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  intakeInferenceFullResponseSchema,
  type IntakeInferenceFullResponse,
} from "./intake-inference-full-response.js";

/** Keyset page of exposure inferences records */
export type IntakeInferenceListResponse = {
  data?: IntakeInferenceFullResponse[];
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

const intakeInferenceListResponseProperties: s.Shape<IntakeInferenceListResponse> = {
  data: s.optional(s.array(s.lazy(() => intakeInferenceFullResponseSchema))),
  total: s.optional(s.int()),
  suggestions: s.optional(s.array(s.string())),
  limit: s.optional(s.int()),
  nextCursor: s.optionalNullable(s.string()),
};

export const intakeInferenceListResponseInternalSchema: Schema<IntakeInferenceListResponse> =
  s.object<IntakeInferenceListResponse>(intakeInferenceListResponseProperties, {
    additionalProperties: s.json(),
  });

export const intakeInferenceListResponseSchema: Schema<IntakeInferenceListResponse> = s.lazySchema(() =>
  s.object<IntakeInferenceListResponse>(
    {
      ...intakeInferenceListResponseProperties,
      limit: s.optional(s.int().check(s.gte(1), s.lte(10000))),
    },
    { additionalProperties: s.json() },
  ),
);
