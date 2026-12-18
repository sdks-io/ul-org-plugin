import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Exposure card summary row from the exposure cache */
export type ExposureCardResponse = {
  /** Display order for the fixed exposure card row */
  displayOrder?: number;
  /** Source data label for the exposure card row */
  sourceData?: string;
  /** Distinct CiChem identifier count */
  cichemCount?: number;
  /** Distinct CiChem identifier count across all exposure card sources */
  totalCount?: number;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const exposureCardResponseSchema: Schema<ExposureCardResponse> = s.object<ExposureCardResponse>(
  {
    displayOrder: s.optional(s.int()),
    sourceData: s.optional(s.string()),
    cichemCount: s.optional(s.int()),
    totalCount: s.optional(s.int()),
  },
  { additionalProperties: s.json() },
);
