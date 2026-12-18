import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  inVivoSummaryProjectionResponseSchema,
  type InVivoSummaryProjectionResponse,
} from "./in-vivo-summary-projection-response.js";

/** Search response wrapper for in vivo summary endocrine-screening projection */
export type InVivoEndocrineScreeningSearchResponse = {
  /** In vivo summary projection records */
  data?: InVivoSummaryProjectionResponse[];
  /** Total number of matching records */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** @default "in-vivo-endocrine-screening" */
  projection?: "in-vivo-endocrine-screening";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const inVivoEndocrineScreeningSearchResponseSchema: Schema<InVivoEndocrineScreeningSearchResponse> =
  s.object<InVivoEndocrineScreeningSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => inVivoSummaryProjectionResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("in-vivo-endocrine-screening"), "in-vivo-endocrine-screening"),
    },
    { additionalProperties: s.json() },
  );
