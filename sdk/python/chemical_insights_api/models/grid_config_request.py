from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class GridConfigRequest(SdkBaseModel):
    """Request body for creating a new UI grid configuration."""

    grid_key: Optional[str] = Field(default=UNSET, alias="gridKey")
    """Unique logical identifier for the grid. Must not already exist."""

    grid_name: Optional[str] = Field(default=UNSET, alias="gridName")
    """Human-readable name of the grid."""

    description: Optional[str] = UNSET
    """Optional description of the grid purpose."""

    dataset_key: Optional[str] = Field(default=UNSET, alias="datasetKey")
    """Reference key identifying the data source or dataset contract."""

    version_no: Optional[int] = Field(default=UNSET, alias="versionNo")
    """Version number of the grid definition. Defaults to 1."""

    status: Optional[str] = UNSET
    """Lifecycle status of the grid. Must be DRAFT, PUBLISHED, or RETIRED."""

    is_active: Optional[bool] = Field(default=UNSET, alias="isActive")
    """Indicates whether the grid definition is active. Defaults to true."""

    pagination_enabled: Optional[bool] = Field(default=UNSET, alias="paginationEnabled")
    """Indicates whether pagination is enabled. Defaults to true."""

    page_size_default: Optional[int] = Field(default=UNSET, alias="pageSizeDefault")
    """Default number of rows per page. Must be greater than 0. Defaults to 25."""

    page_size_max: Optional[int] = Field(default=UNSET, alias="pageSizeMax")
    """Maximum allowed rows per page. Must be >= pageSizeDefault. Defaults to 500."""

    row_selection_mode: Optional[str] = Field(default=UNSET, alias="rowSelectionMode")
    """Row selection behavior. Must be single, multiple, or none."""

    default_sort_enabled: Optional[bool] = Field(default=UNSET, alias="defaultSortEnabled")
    """Indicates whether default sorting is applied. Defaults to false."""

    group_display_type: Optional[str] = Field(default=UNSET, alias="groupDisplayType")
    """Row grouping display behavior. Must be singleColumn, multipleColumns, or groupRows."""

    detail_grid_key: Optional[str] = Field(default=UNSET, alias="detailGridKey")
    """Optional grid_key of the detail grid for master-detail layouts. Must reference an existing grid and must not
    equal gridKey."""


class GridConfigRequestDict(TypedDict):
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
