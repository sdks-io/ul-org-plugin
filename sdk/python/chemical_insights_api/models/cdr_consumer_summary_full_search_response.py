from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .cdr_consumer_summary_response import CdrConsumerSummaryResponse, CdrConsumerSummaryResponseDict


class CdrConsumerSummaryFullSearchResponse(SdkBaseModel):
    """Search response wrapper for CDR consumer summary batch search"""

    data: Optional[list[CdrConsumerSummaryResponse]] = UNSET
    """CDR consumer summary full records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""


class CdrConsumerSummaryFullSearchResponseDict(TypedDict):
    data: NotRequired[list[CdrConsumerSummaryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
