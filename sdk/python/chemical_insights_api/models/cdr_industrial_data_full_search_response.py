from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .cdr_industrial_data_response import CdrIndustrialDataResponse, CdrIndustrialDataResponseDict


class CdrIndustrialDataFullSearchResponse(SdkBaseModel):
    """Search response wrapper for EPA CDR Industrial processing and use data"""

    data: Optional[list[CdrIndustrialDataResponse]] = UNSET
    """EPA CDR Industrial processing and use data records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""


class CdrIndustrialDataFullSearchResponseDict(TypedDict):
    data: NotRequired[list[CdrIndustrialDataResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
