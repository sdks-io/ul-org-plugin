from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .cdr_industrial_summary_response import CdrIndustrialSummaryResponse, CdrIndustrialSummaryResponseDict


class CdrIndustrialSummaryFullSearchResponse(SdkBaseModel):
    """Search response wrapper for Summary of industrial processing and use categories in EPA CDR batch search"""

    data: Optional[list[CdrIndustrialSummaryResponse]] = UNSET
    """Summary of industrial processing and use categories in EPA CDR full records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""


class CdrIndustrialSummaryFullSearchResponseDict(TypedDict):
    data: NotRequired[list[CdrIndustrialSummaryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
