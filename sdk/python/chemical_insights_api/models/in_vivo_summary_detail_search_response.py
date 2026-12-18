from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .in_vivo_summary_detail_response import InVivoSummaryDetailResponse, InVivoSummaryDetailResponseDict


class InVivoSummaryDetailSearchResponse(SdkBaseModel):
    """Search response wrapper for in vivo summary record - detail projection"""

    data: Optional[list[InVivoSummaryDetailResponse]] = UNSET
    """In vivo summary detail records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""

    projection: Literal["detail"] = "detail"


class InVivoSummaryDetailSearchResponseDict(TypedDict):
    data: NotRequired[list[InVivoSummaryDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["detail"]
