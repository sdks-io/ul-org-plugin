from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .list_presence_keyword_definition_detail_response import (
    ListPresenceKeywordDefinitionDetailResponse,
    ListPresenceKeywordDefinitionDetailResponseDict,
)


class ListPresenceKeywordDefinitionDetailSearchResponse(SdkBaseModel):
    """List presence keyword definition search results"""

    data: Optional[list[ListPresenceKeywordDefinitionDetailResponse]] = UNSET
    """List of list presence keyword definition records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Suggested alternatives or corrections"""


class ListPresenceKeywordDefinitionDetailSearchResponseDict(TypedDict):
    data: NotRequired[list[ListPresenceKeywordDefinitionDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
