from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .bioactivity_summary_entry_response import BioactivitySummaryEntryResponse, BioactivitySummaryEntryResponseDict


class BioactivitySummaryListResponse(SdkBaseModel):
    """Keyset page of BioactivitySummary records"""

    data: Optional[list[BioactivitySummaryEntryResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class BioactivitySummaryListResponseDict(TypedDict):
    data: NotRequired[list[BioactivitySummaryEntryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
