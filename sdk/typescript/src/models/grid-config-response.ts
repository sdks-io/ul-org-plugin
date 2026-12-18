import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  gridColumnConfigResponseSchema,
  type GridColumnConfigResponse,
} from "./grid-column-config-response.js";

/** UI grid configuration including grid metadata and ordered column definitions. */
export type GridConfigResponse = {
  /** Primary key for the grid. */
  gridId?: number;
  /** Unique logical identifier for the grid used by frontend and APIs. */
  gridKey?: string;
  /** Human-readable name of the grid. */
  gridName?: string;
  /** Optional description of the grid purpose. */
  description?: string;
  /** Reference key identifying the data source or dataset contract. */
  datasetKey?: string;
  /** Version number of the grid definition. */
  versionNo?: number;
  /** Lifecycle status of the grid definition: DRAFT, PUBLISHED, or RETIRED. */
  status?: string;
  /** Indicates whether the grid definition is active. */
  isActive?: boolean;
  /** Indicates whether pagination is enabled. */
  paginationEnabled?: boolean;
  /** Default number of rows per page. */
  pageSizeDefault?: number;
  /** Maximum allowed number of rows per page. */
  pageSizeMax?: number;
  /** Row selection behavior (single, multiple, none). */
  rowSelectionMode?: string;
  /** Indicates if default sorting is applied. */
  defaultSortEnabled?: boolean;
  /** Specifies row grouping display behavior (singleColumn, multipleColumns, groupRows). */
  groupDisplayType?: string;
  /**
   * Optional grid_key of the detail grid used in a master-detail layout. Null for standard grids.
   */
  detailGridKey?: string;
  /**
   * Nested detail grid configuration when detailGridKey is set. Null for standard grids. Loaded one
   * level deep only. (Recursive: same shape as `GridConfigResponse`.)
   */
  detailGrid?: Record<string, unknown>;
  columns?: GridColumnConfigResponse[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const gridConfigResponseSchema: Schema<GridConfigResponse> = s.object<GridConfigResponse>(
  {
    gridId: s.optional(s.int()),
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
    detailGrid: s.optional(s.record(s.string(), s.unknown())),
    columns: s.optional(s.array(s.lazy(() => gridColumnConfigResponseSchema))),
  },
  { additionalProperties: s.json() },
);
