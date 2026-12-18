from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .mc_summary_response import McSummaryResponse, McSummaryResponseDict


class McSummaryListResponse(SdkBaseModel):
    """Keyset page of McSummary records"""

    data: Optional[list[McSummaryResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""

    projection: Literal["list"] = "list"


class McSummaryListResponseDict(TypedDict):
    data: NotRequired[list[McSummaryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
    projection: Literal["list"]
