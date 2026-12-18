from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .list_presence_keyword_definition_detail_response import (
    ListPresenceKeywordDefinitionDetailResponse,
    ListPresenceKeywordDefinitionDetailResponseDict,
)


class ListPresenceKeywordDefinitionListResponse(SdkBaseModel):
    """Keyset page of list presence keyword definitions"""

    data: Optional[list[ListPresenceKeywordDefinitionDetailResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class ListPresenceKeywordDefinitionListResponseDict(TypedDict):
    data: NotRequired[list[ListPresenceKeywordDefinitionDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
