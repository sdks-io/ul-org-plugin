from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .sc_summary_assay_list_response import ScSummaryAssayListResponse, ScSummaryAssayListResponseDict


class ScSummaryAssayListSearchResponse(SdkBaseModel):
    """Search response wrapper for sc bioactivity summary by assay list"""

    data: Optional[list[ScSummaryAssayListResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET


class ScSummaryAssayListSearchResponseDict(TypedDict):
    data: NotRequired[list[ScSummaryAssayListResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
