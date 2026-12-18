from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .sc_summary_response import ScSummaryResponse, ScSummaryResponseDict


class ScSummarySearchResponse(SdkBaseModel):
    """Search response wrapper for sc bioactivity summary"""

    data: Optional[list[ScSummaryResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET


class ScSummarySearchResponseDict(TypedDict):
    data: NotRequired[list[ScSummaryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
