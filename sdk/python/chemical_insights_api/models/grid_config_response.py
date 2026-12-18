from __future__ import annotations

from typing import Any

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .grid_column_config_response import GridColumnConfigResponse, GridColumnConfigResponseDict


class GridConfigResponse(SdkBaseModel):
    """UI grid configuration including grid metadata and ordered column definitions."""

    grid_id: Optional[int] = Field(default=UNSET, alias="gridId")
    """Primary key for the grid."""

    grid_key: Optional[str] = Field(default=UNSET, alias="gridKey")
    """Unique logical identifier for the grid used by frontend and APIs."""

    grid_name: Optional[str] = Field(default=UNSET, alias="gridName")
    """Human-readable name of the grid."""

    description: Optional[str] = UNSET
    """Optional description of the grid purpose."""

    dataset_key: Optional[str] = Field(default=UNSET, alias="datasetKey")
    """Reference key identifying the data source or dataset contract."""

    version_no: Optional[int] = Field(default=UNSET, alias="versionNo")
    """Version number of the grid definition."""

    status: Optional[str] = UNSET
    """Lifecycle status of the grid definition: DRAFT, PUBLISHED, or RETIRED."""

    is_active: Optional[bool] = Field(default=UNSET, alias="isActive")
    """Indicates whether the grid definition is active."""

    pagination_enabled: Optional[bool] = Field(default=UNSET, alias="paginationEnabled")
    """Indicates whether pagination is enabled."""

    page_size_default: Optional[int] = Field(default=UNSET, alias="pageSizeDefault")
    """Default number of rows per page."""

    page_size_max: Optional[int] = Field(default=UNSET, alias="pageSizeMax")
    """Maximum allowed number of rows per page."""

    row_selection_mode: Optional[str] = Field(default=UNSET, alias="rowSelectionMode")
    """Row selection behavior (single, multiple, none)."""

    default_sort_enabled: Optional[bool] = Field(default=UNSET, alias="defaultSortEnabled")
    """Indicates if default sorting is applied."""

    group_display_type: Optional[str] = Field(default=UNSET, alias="groupDisplayType")
    """Specifies row grouping display behavior (singleColumn, multipleColumns, groupRows)."""

    detail_grid_key: Optional[str] = Field(default=UNSET, alias="detailGridKey")
    """Optional grid_key of the detail grid used in a master-detail layout. Null for standard grids."""

    detail_grid: Optional[dict[str, Any]] = Field(default=UNSET, alias="detailGrid")
    """Nested detail grid configuration when detailGridKey is set. Null for standard grids. Loaded one level deep only.
    (Recursive: same shape as ``GridConfigResponse``.)"""

    columns: Optional[list[GridColumnConfigResponse]] = UNSET


class GridConfigResponseDict(TypedDict):
    grid_id: NotRequired[int]
    grid_key: NotRequired[str]
    grid_name: NotRequired[str]
    description: NotRequired[str]
    dataset_key: NotRequired[str]
    version_no: NotRequired[int]
    status: NotRequired[str]
    is_active: NotRequired[bool]
    pagination_enabled: NotRequired[bool]
    page_size_default: NotRequired[int]
    page_size_max: NotRequired[int]
    row_selection_mode: NotRequired[str]
    default_sort_enabled: NotRequired[bool]
    group_display_type: NotRequired[str]
    detail_grid_key: NotRequired[str]
    detail_grid: NotRequired[dict[str, Any]]
    columns: NotRequired[list[GridColumnConfigResponseDict]]
