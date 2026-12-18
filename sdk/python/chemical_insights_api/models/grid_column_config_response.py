from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class GridColumnConfigResponse(SdkBaseModel):
    """Column definition for a UI grid."""

    grid_column_id: Optional[int] = Field(default=UNSET, alias="gridColumnId")
    """Primary key for the grid column."""

    field_name: Optional[str] = Field(default=UNSET, alias="fieldName")
    """Field name from the dataset mapped to this column."""

    header_name: Optional[str] = Field(default=UNSET, alias="headerName")
    """Display label for the column header."""

    display_order: Optional[int] = Field(default=UNSET, alias="displayOrder")
    """Order in which the column appears in the grid."""

    data_type: Optional[str] = Field(default=UNSET, alias="dataType")
    """Logical data type of the column."""

    visible_default: Optional[bool] = Field(default=UNSET, alias="visibleDefault")
    """Indicates if the column is visible by default."""

    sortable: Optional[bool] = UNSET
    """Indicates if sorting is enabled."""

    resizable: Optional[bool] = UNSET
    """Indicates if column resizing is allowed."""

    filterable: Optional[bool] = UNSET
    """Indicates if filtering is enabled."""

    filter_type: Optional[str] = Field(default=UNSET, alias="filterType")
    """Type of filter to apply (text, number, date, set, boolean, none)."""

    width: Optional[int] = UNSET
    """Fixed column width."""

    min_width: Optional[int] = Field(default=UNSET, alias="minWidth")
    """Minimum column width."""

    max_width: Optional[int] = Field(default=UNSET, alias="maxWidth")
    """Maximum column width."""

    flex: Optional[int] = UNSET
    """Flex grow value for responsive layout. Defaults to a non-zero value when width is not set."""

    pinned: Optional[str] = UNSET
    """Column pin position (left or right)."""

    editable: Optional[bool] = UNSET
    """Indicates if the cell is editable."""

    wrap_text: Optional[bool] = Field(default=UNSET, alias="wrapText")
    """Indicates if cell text should wrap."""

    auto_height: Optional[bool] = Field(default=UNSET, alias="autoHeight")
    """Indicates if row height auto-adjusts based on content."""

    row_group: Optional[bool] = Field(default=UNSET, alias="rowGroup")
    """Indicates if the column participates in row grouping."""

    row_group_index: Optional[int] = Field(default=UNSET, alias="rowGroupIndex")
    """Order of grouping when multiple columns are grouped (0-based)."""

    sort_default_direction: Optional[str] = Field(default=UNSET, alias="sortDefaultDirection")
    """Default sort direction (asc, desc)."""

    sort_default_order: Optional[int] = Field(default=UNSET, alias="sortDefaultOrder")
    """Priority of default sorting when multiple columns are sorted."""

    tooltip_field: Optional[str] = Field(default=UNSET, alias="tooltipField")
    """Field used for tooltip content."""

    header_tooltip: Optional[str] = Field(default=UNSET, alias="headerTooltip")
    """Tooltip text for column header."""

    export_label: Optional[str] = Field(default=UNSET, alias="exportLabel")
    """Label to use when exporting data."""

    is_active: Optional[bool] = Field(default=UNSET, alias="isActive")
    """Indicates whether the column definition is active."""


class GridColumnConfigResponseDict(TypedDict):
    grid_column_id: NotRequired[int]
    field_name: NotRequired[str]
    header_name: NotRequired[str]
    display_order: NotRequired[int]
    data_type: NotRequired[str]
    visible_default: NotRequired[bool]
    sortable: NotRequired[bool]
    resizable: NotRequired[bool]
    filterable: NotRequired[bool]
    filter_type: NotRequired[str]
    width: NotRequired[int]
    min_width: NotRequired[int]
    max_width: NotRequired[int]
    flex: NotRequired[int]
    pinned: NotRequired[str]
    editable: NotRequired[bool]
    wrap_text: NotRequired[bool]
    auto_height: NotRequired[bool]
    row_group: NotRequired[bool]
    row_group_index: NotRequired[int]
    sort_default_direction: NotRequired[str]
    sort_default_order: NotRequired[int]
    tooltip_field: NotRequired[str]
    header_tooltip: NotRequired[str]
    export_label: NotRequired[str]
    is_active: NotRequired[bool]
