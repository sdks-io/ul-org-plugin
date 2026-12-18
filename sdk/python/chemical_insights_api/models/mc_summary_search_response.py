from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .mc_summary_response import McSummaryResponse, McSummaryResponseDict


class McSummarySearchResponse(SdkBaseModel):
    """Search response wrapper for mc bioactivity summary"""

    data: Optional[list[McSummaryResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET


class McSummarySearchResponseDict(TypedDict):
    data: NotRequired[list[McSummaryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
