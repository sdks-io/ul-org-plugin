from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .bioactivity_summary_entry_response import BioactivitySummaryEntryResponse, BioactivitySummaryEntryResponseDict


class BioactivitySummaryEntrySearchResponse(SdkBaseModel):
    """Search response wrapper for bioactivity-summary"""

    data: Optional[list[BioactivitySummaryEntryResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET
    projection: Literal["detail"] = "detail"


class BioactivitySummaryEntrySearchResponseDict(TypedDict):
    data: NotRequired[list[BioactivitySummaryEntryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["detail"]
