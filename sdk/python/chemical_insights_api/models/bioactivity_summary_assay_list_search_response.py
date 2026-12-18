from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .bioactivity_summary_assay_list_response import (
    BioactivitySummaryAssayListResponse,
    BioactivitySummaryAssayListResponseDict,
)


class BioactivitySummaryAssayListSearchResponse(SdkBaseModel):
    """Search response wrapper for bioactivity-summary-by-assay-list"""

    data: Optional[list[BioactivitySummaryAssayListResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET
    projection: Literal["detail"] = "detail"


class BioactivitySummaryAssayListSearchResponseDict(TypedDict):
    data: NotRequired[list[BioactivitySummaryAssayListResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["detail"]
