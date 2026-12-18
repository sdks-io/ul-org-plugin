import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type UseSummaryResponse = {
  /** Category label describing the type of data being counted */
  label?: string;
  /** Total count of distinct records in this category for the given chemical */
  totalCount?: number;
  /** Display order for UI presentation */
  displayOrder?: number;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const useSummaryResponseSchema: Schema<UseSummaryResponse> = s.object<UseSummaryResponse>(
  {
    label: s.optional(s.string()),
    totalCount: s.optional(s.int()),
    displayOrder: s.optional(s.int()),
  },
  { additionalProperties: s.json() },
);
