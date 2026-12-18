from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .assay_list_summary_response import AssayListSummaryResponse, AssayListSummaryResponseDict


class AssayListListResponse(SdkBaseModel):
    """Keyset page of AssayLists records"""

    data: Optional[list[AssayListSummaryResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class AssayListListResponseDict(TypedDict):
    data: NotRequired[list[AssayListSummaryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
