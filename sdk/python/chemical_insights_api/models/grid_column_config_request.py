from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class GridColumnConfigRequest(SdkBaseModel):
    """Request body for creating a new column definition for a UI grid."""

    field_name: Optional[str] = Field(default=UNSET, alias="fieldName")
    """Field name from the dataset mapped to this column. Must be unique within the grid."""

    header_name: Optional[str] = Field(default=UNSET, alias="headerName")
    """Display label shown in the grid column header."""

    display_order: Optional[int] = Field(default=UNSET, alias="displayOrder")
    """Order in which the column appears. Must be unique within the grid."""

    data_type: Optional[str] = Field(default=UNSET, alias="dataType")
    """Logical data type: string, text, number, integer, decimal, boolean, date, datetime, enum, or link."""

    visible_default: Optional[bool] = Field(default=UNSET, alias="visibleDefault")
    """Indicates whether the column is visible by default. Defaults to true."""

    sortable: Optional[bool] = UNSET
    """Indicates whether sorting is enabled. Defaults to true."""

    resizable: Optional[bool] = UNSET
    """Indicates whether column resizing is allowed. Defaults to true."""

    filterable: Optional[bool] = UNSET
    """Indicates whether filtering is enabled. Defaults to true."""

    filter_type: Optional[str] = Field(default=UNSET, alias="filterType")
    """Type of filter to apply: text, number, date, set, boolean, or none."""

    width: Optional[int] = UNSET
    """Fixed column width in pixels. If provided, flex must be null and value must be > 0."""

    min_width: Optional[int] = Field(default=UNSET, alias="minWidth")
    """Minimum column width in pixels. Must be > 0 when provided."""

    max_width: Optional[int] = Field(default=UNSET, alias="maxWidth")
    """Maximum column width in pixels. Must be > 0 and >= minWidth when provided."""

    flex: Optional[int] = UNSET
    """Flex grow value. Required when width is null. Must be > 0."""

    pinned: Optional[str] = UNSET
    """Column pin position: left or right. Null means unpinned."""

    editable: Optional[bool] = UNSET
    """Indicates whether cells in this column are editable. Defaults to false."""

    wrap_text: Optional[bool] = Field(default=UNSET, alias="wrapText")
    """Indicates whether cell text should wrap. Defaults to false."""

    auto_height: Optional[bool] = Field(default=UNSET, alias="autoHeight")
    """Indicates whether row height auto-adjusts based on content. Defaults to false."""

    row_group: Optional[bool] = Field(default=UNSET, alias="rowGroup")
    """Indicates whether this column participates in row grouping. Defaults to false."""

    row_group_index: Optional[int] = Field(default=UNSET, alias="rowGroupIndex")
    """Zero-based grouping order. Required when rowGroup is true. Must be null when rowGroup is false."""

    sort_default_direction: Optional[str] = Field(default=UNSET, alias="sortDefaultDirection")
    """Default sort direction: asc or desc. Null means no default sort."""

    sort_default_order: Optional[int] = Field(default=UNSET, alias="sortDefaultOrder")
    """Priority of default sorting when multiple columns are sorted. Must be >= 0 when provided."""

    tooltip_field: Optional[str] = Field(default=UNSET, alias="tooltipField")
    """Field used for tooltip content."""

    header_tooltip: Optional[str] = Field(default=UNSET, alias="headerTooltip")
    """Tooltip text displayed on the column header."""

    export_label: Optional[str] = Field(default=UNSET, alias="exportLabel")
    """Label used when exporting this column."""

    is_active: Optional[bool] = Field(default=UNSET, alias="isActive")
    """Indicates whether the column definition is active. Defaults to true."""


class GridColumnConfigRequestDict(TypedDict):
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
