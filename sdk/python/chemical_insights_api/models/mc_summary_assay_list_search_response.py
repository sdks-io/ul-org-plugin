from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .mc_summary_assay_list_response import McSummaryAssayListResponse, McSummaryAssayListResponseDict


class McSummaryAssayListSearchResponse(SdkBaseModel):
    """Search response wrapper for mc bioactivity summary by assay list"""

    data: Optional[list[McSummaryAssayListResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET


class McSummaryAssayListSearchResponseDict(TypedDict):
    data: NotRequired[list[McSummaryAssayListResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
