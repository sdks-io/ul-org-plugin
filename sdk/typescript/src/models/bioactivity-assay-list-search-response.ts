import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  bioactivityAssayListResponseSchema,
  type BioactivityAssayListResponse,
} from "./bioactivity-assay-list-response.js";

/** Search response wrapper for bioactivity-by-assay-list */
export type BioactivityAssayListSearchResponse = {
  data?: BioactivityAssayListResponse[];
  total?: number;
  suggestions?: string[];
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivityAssayListSearchResponseSchema: Schema<BioactivityAssayListSearchResponse> =
  s.object<BioactivityAssayListSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => bioactivityAssayListResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
