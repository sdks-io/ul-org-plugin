from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .list_presence_response import ListPresenceResponse, ListPresenceResponseDict


class ListPresenceFullSearchResponse(SdkBaseModel):
    """Search response wrapper for list presence"""

    data: Optional[list[ListPresenceResponse]] = UNSET
    """List presence records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""


class ListPresenceFullSearchResponseDict(TypedDict):
    data: NotRequired[list[ListPresenceResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
