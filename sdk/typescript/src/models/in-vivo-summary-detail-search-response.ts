import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  inVivoSummaryDetailResponseSchema,
  type InVivoSummaryDetailResponse,
} from "./in-vivo-summary-detail-response.js";

/** Search response wrapper for in vivo summary record - detail projection */
export type InVivoSummaryDetailSearchResponse = {
  /** In vivo summary detail records */
  data?: InVivoSummaryDetailResponse[];
  /** Total number of matching records */
  total?: number;
  /** Optional suggestions for related search values */
  suggestions?: string[];
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const inVivoSummaryDetailSearchResponseSchema: Schema<InVivoSummaryDetailSearchResponse> =
  s.object<InVivoSummaryDetailSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => inVivoSummaryDetailResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
