from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .bioactivity_summary_assay_list_response import (
    BioactivitySummaryAssayListResponse,
    BioactivitySummaryAssayListResponseDict,
)


class BioactivitySummaryAssayListListResponse(SdkBaseModel):
    """Keyset page of BioactivitySummaryAssayList records"""

    data: Optional[list[BioactivitySummaryAssayListResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class BioactivitySummaryAssayListListResponseDict(TypedDict):
    data: NotRequired[list[BioactivitySummaryAssayListResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
