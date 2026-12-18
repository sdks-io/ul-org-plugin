from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .bioactivity_summary_response import BioactivitySummaryResponse, BioactivitySummaryResponseDict


class BioactivitySearchResponse(SdkBaseModel):
    """Search response wrapper for bioactivity"""

    data: Optional[list[BioactivitySummaryResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET
    projection: Literal["detail"] = "detail"


class BioactivitySearchResponseDict(TypedDict):
    data: NotRequired[list[BioactivitySummaryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["detail"]
