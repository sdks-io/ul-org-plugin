from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .in_vivo_summary_detail_response import InVivoSummaryDetailResponse, InVivoSummaryDetailResponseDict


class InVivoSummaryListResponse(SdkBaseModel):
    """Keyset page of in vivo summary records"""

    data: Optional[list[InVivoSummaryDetailResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class InVivoSummaryListResponseDict(TypedDict):
    data: NotRequired[list[InVivoSummaryDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
