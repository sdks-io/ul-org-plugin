import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Request body for creating a new column definition for a UI grid. */
export type GridColumnConfigRequest = {
  /** Field name from the dataset mapped to this column. Must be unique within the grid. */
  fieldName?: string;
  /** Display label shown in the grid column header. */
  headerName?: string;
  /** Order in which the column appears. Must be unique within the grid. */
  displayOrder?: number;
  /**
   * Logical data type: string, text, number, integer, decimal, boolean, date, datetime, enum, or
   * link.
   */
  dataType?: string;
  /** Indicates whether the column is visible by default. Defaults to true. */
  visibleDefault?: boolean;
  /** Indicates whether sorting is enabled. Defaults to true. */
  sortable?: boolean;
  /** Indicates whether column resizing is allowed. Defaults to true. */
  resizable?: boolean;
  /** Indicates whether filtering is enabled. Defaults to true. */
  filterable?: boolean;
  /** Type of filter to apply: text, number, date, set, boolean, or none. */
  filterType?: string;
  /** Fixed column width in pixels. If provided, flex must be null and value must be > 0. */
  width?: number;
  /** Minimum column width in pixels. Must be > 0 when provided. */
  minWidth?: number;
  /** Maximum column width in pixels. Must be > 0 and >= minWidth when provided. */
  maxWidth?: number;
  /** Flex grow value. Required when width is null. Must be > 0. */
  flex?: number;
  /** Column pin position: left or right. Null means unpinned. */
  pinned?: string;
  /** Indicates whether cells in this column are editable. Defaults to false. */
  editable?: boolean;
  /** Indicates whether cell text should wrap. Defaults to false. */
  wrapText?: boolean;
  /** Indicates whether row height auto-adjusts based on content. Defaults to false. */
  autoHeight?: boolean;
  /** Indicates whether this column participates in row grouping. Defaults to false. */
  rowGroup?: boolean;
  /**
   * Zero-based grouping order. Required when rowGroup is true. Must be null when rowGroup is false.
   */
  rowGroupIndex?: number;
  /** Default sort direction: asc or desc. Null means no default sort. */
  sortDefaultDirection?: string;
  /** Priority of default sorting when multiple columns are sorted. Must be >= 0 when provided. */
  sortDefaultOrder?: number;
  /** Field used for tooltip content. */
  tooltipField?: string;
  /** Tooltip text displayed on the column header. */
  headerTooltip?: string;
  /** Label used when exporting this column. */
  exportLabel?: string;
  /** Indicates whether the column definition is active. Defaults to true. */
  isActive?: boolean;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const gridColumnConfigRequestSchema: Schema<GridColumnConfigRequest> =
  s.object<GridColumnConfigRequest>(
    {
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
