import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Request body for creating a new UI grid configuration. */
export type GridConfigRequest = {
  /** Unique logical identifier for the grid. Must not already exist. */
  gridKey?: string;
  /** Human-readable name of the grid. */
  gridName?: string;
  /** Optional description of the grid purpose. */
  description?: string;
  /** Reference key identifying the data source or dataset contract. */
  datasetKey?: string;
  /** Version number of the grid definition. Defaults to 1. */
  versionNo?: number;
  /** Lifecycle status of the grid. Must be DRAFT, PUBLISHED, or RETIRED. */
  status?: string;
  /** Indicates whether the grid definition is active. Defaults to true. */
  isActive?: boolean;
  /** Indicates whether pagination is enabled. Defaults to true. */
  paginationEnabled?: boolean;
  /** Default number of rows per page. Must be greater than 0. Defaults to 25. */
  pageSizeDefault?: number;
  /** Maximum allowed rows per page. Must be >= pageSizeDefault. Defaults to 500. */
  pageSizeMax?: number;
  /** Row selection behavior. Must be single, multiple, or none. */
  rowSelectionMode?: string;
  /** Indicates whether default sorting is applied. Defaults to false. */
  defaultSortEnabled?: boolean;
  /** Row grouping display behavior. Must be singleColumn, multipleColumns, or groupRows. */
  groupDisplayType?: string;
  /**
   * Optional grid_key of the detail grid for master-detail layouts. Must reference an existing grid
   * and must not equal gridKey.
   */
  detailGridKey?: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const gridConfigRequestSchema: Schema<GridConfigRequest> = s.object<GridConfigRequest>(
  {
    gridKey: s.optional(s.string()),
    gridName: s.optional(s.string()),
    description: s.optional(s.string()),
    datasetKey: s.optional(s.string()),
    versionNo: s.optional(s.int()),
    status: s.optional(s.string()),
    isActive: s.optional(s.boolean()),
    paginationEnabled: s.optional(s.boolean()),
    pageSizeDefault: s.optional(s.int()),
    pageSizeMax: s.optional(s.int()),
    rowSelectionMode: s.optional(s.string()),
    defaultSortEnabled: s.optional(s.boolean()),
    groupDisplayType: s.optional(s.string()),
    detailGridKey: s.optional(s.string()),
  },
  { additionalProperties: s.json() },
);
