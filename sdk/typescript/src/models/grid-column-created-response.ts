import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Confirmation of a newly created grid column. */
export type GridColumnCreatedResponse = {
  /** Primary key of the created column. */
  gridColumnId?: number;
  /** Field name from the dataset mapped to this column. */
  fieldName?: string;
  /** Display label shown in the grid column header. */
  headerName?: string;
  /** Order in which the column appears in the grid. */
  displayOrder?: number;
  /** Indicates whether the column definition is active. */
  isActive?: boolean;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const gridColumnCreatedResponseSchema: Schema<GridColumnCreatedResponse> =
  s.object<GridColumnCreatedResponse>(
    {
      gridColumnId: s.optional(s.int()),
      fieldName: s.optional(s.string()),
      headerName: s.optional(s.string()),
      displayOrder: s.optional(s.int()),
      isActive: s.optional(s.boolean()),
    },
    { additionalProperties: s.json() },
  );
