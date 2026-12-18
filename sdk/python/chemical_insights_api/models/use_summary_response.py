from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class UseSummaryResponse(SdkBaseModel):
    label: Optional[str] = UNSET
    """Category label describing the type of data being counted"""

    total_count: Optional[int] = Field(default=UNSET, alias="totalCount")
    """Total count of distinct records in this category for the given chemical"""

    display_order: Optional[int] = Field(default=UNSET, alias="displayOrder")
    """Display order for UI presentation"""


class UseSummaryResponseDict(TypedDict):
    label: NotRequired[str]
    total_count: NotRequired[int]
    display_order: NotRequired[int]
