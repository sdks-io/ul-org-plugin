from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .assay_list_summary_response import AssayListSummaryResponse, AssayListSummaryResponseDict


class AssayListSearchResponse(SdkBaseModel):
    """Search response wrapper for assay lists"""

    data: Optional[list[AssayListSummaryResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET


class AssayListSearchResponseDict(TypedDict):
    data: NotRequired[list[AssayListSummaryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
