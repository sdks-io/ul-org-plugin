from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .minimum_bioactivity_response import MinimumBioactivityResponse, MinimumBioactivityResponseDict


class MinimumBioactivitySearchResponse(SdkBaseModel):
    """Search response wrapper for minimum bioactivity"""

    data: Optional[list[MinimumBioactivityResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET


class MinimumBioactivitySearchResponseDict(TypedDict):
    data: NotRequired[list[MinimumBioactivityResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
