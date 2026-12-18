import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Column definition for a UI grid. */
export type GridColumnConfigResponse = {
  /** Primary key for the grid column. */
  gridColumnId?: number;
  /** Field name from the dataset mapped to this column. */
  fieldName?: string;
  /** Display label for the column header. */
  headerName?: string;
  /** Order in which the column appears in the grid. */
  displayOrder?: number;
  /** Logical data type of the column. */
  dataType?: string;
  /** Indicates if the column is visible by default. */
  visibleDefault?: boolean;
  /** Indicates if sorting is enabled. */
  sortable?: boolean;
  /** Indicates if column resizing is allowed. */
  resizable?: boolean;
  /** Indicates if filtering is enabled. */
  filterable?: boolean;
  /** Type of filter to apply (text, number, date, set, boolean, none). */
  filterType?: string;
  /** Fixed column width. */
  width?: number;
  /** Minimum column width. */
  minWidth?: number;
  /** Maximum column width. */
  maxWidth?: number;
  /** Flex grow value for responsive layout. Defaults to a non-zero value when width is not set. */
  flex?: number;
  /** Column pin position (left or right). */
  pinned?: string;
  /** Indicates if the cell is editable. */
  editable?: boolean;
  /** Indicates if cell text should wrap. */
  wrapText?: boolean;
  /** Indicates if row height auto-adjusts based on content. */
  autoHeight?: boolean;
  /** Indicates if the column participates in row grouping. */
  rowGroup?: boolean;
  /** Order of grouping when multiple columns are grouped (0-based). */
  rowGroupIndex?: number;
  /** Default sort direction (asc, desc). */
  sortDefaultDirection?: string;
  /** Priority of default sorting when multiple columns are sorted. */
  sortDefaultOrder?: number;
  /** Field used for tooltip content. */
  tooltipField?: string;
  /** Tooltip text for column header. */
  headerTooltip?: string;
  /** Label to use when exporting data. */
  exportLabel?: string;
  /** Indicates whether the column definition is active. */
  isActive?: boolean;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const gridColumnConfigResponseSchema: Schema<GridColumnConfigResponse> =
  s.object<GridColumnConfigResponse>(
    {
      gridColumnId: s.optional(s.int()),
      fieldName: s.optional(s.string()),
      headerName: s.optional(s.string()),
      displayOrder: s.optional(s.int()),
      dataType: s.optional(s.string()),
      visibleDefault: s.optional(s.boolean()),
      sortable: s.optional(s.boolean()),
      resizable: s.optional(s.boolean()),
      filterable: s.optional(s.boolean()),
      filterType: s.optional(s.string()),
      width: s.optional(s.int()),
      minWidth: s.optional(s.int()),
      maxWidth: s.optional(s.int()),
      flex: s.optional(s.int()),
      pinned: s.optional(s.string()),
      editable: s.optional(s.boolean()),
      wrapText: s.optional(s.boolean()),
      autoHeight: s.optional(s.boolean()),
      rowGroup: s.optional(s.boolean()),
      rowGroupIndex: s.optional(s.int()),
      sortDefaultDirection: s.optional(s.string()),
      sortDefaultOrder: s.optional(s.int()),
      tooltipField: s.optional(s.string()),
      headerTooltip: s.optional(s.string()),
      exportLabel: s.optional(s.string()),
      isActive: s.optional(s.boolean()),
    },
    { additionalProperties: s.json() },
  );
