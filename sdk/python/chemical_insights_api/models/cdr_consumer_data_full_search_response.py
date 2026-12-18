from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .cdr_consumer_data_response import CdrConsumerDataResponse, CdrConsumerDataResponseDict


class CdrConsumerDataFullSearchResponse(SdkBaseModel):
    """Search response wrapper for CDR consumer data"""

    data: Optional[list[CdrConsumerDataResponse]] = UNSET
    """CDR consumer data records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""


class CdrConsumerDataFullSearchResponseDict(TypedDict):
    data: NotRequired[list[CdrConsumerDataResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
