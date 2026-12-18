from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .skin_sensitization_summary_response import SkinSensitizationSummaryResponse, SkinSensitizationSummaryResponseDict


class SkinSensitizationSummarySearchResponse(SdkBaseModel):
    """Search response wrapper for skin sensitization summary projection"""

    data: Optional[list[SkinSensitizationSummaryResponse]] = UNSET
    """Skin sensitization summary records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""


class SkinSensitizationSummarySearchResponseDict(TypedDict):
    data: NotRequired[list[SkinSensitizationSummaryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
