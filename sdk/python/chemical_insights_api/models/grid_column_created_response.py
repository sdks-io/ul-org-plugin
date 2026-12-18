from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class GridColumnCreatedResponse(SdkBaseModel):
    """Confirmation of a newly created grid column."""

    grid_column_id: Optional[int] = Field(default=UNSET, alias="gridColumnId")
    """Primary key of the created column."""

    field_name: Optional[str] = Field(default=UNSET, alias="fieldName")
    """Field name from the dataset mapped to this column."""

    header_name: Optional[str] = Field(default=UNSET, alias="headerName")
    """Display label shown in the grid column header."""

    display_order: Optional[int] = Field(default=UNSET, alias="displayOrder")
    """Order in which the column appears in the grid."""

    is_active: Optional[bool] = Field(default=UNSET, alias="isActive")
    """Indicates whether the column definition is active."""


class GridColumnCreatedResponseDict(TypedDict):
    grid_column_id: NotRequired[int]
    field_name: NotRequired[str]
    header_name: NotRequired[str]
    display_order: NotRequired[int]
    is_active: NotRequired[bool]
