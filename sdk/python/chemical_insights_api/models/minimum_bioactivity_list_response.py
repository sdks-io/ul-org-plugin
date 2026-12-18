from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .minimum_bioactivity_response import MinimumBioactivityResponse, MinimumBioactivityResponseDict


class MinimumBioactivityListResponse(SdkBaseModel):
    """Keyset page of MinimumBioactivity records"""

    data: Optional[list[MinimumBioactivityResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class MinimumBioactivityListResponseDict(TypedDict):
    data: NotRequired[list[MinimumBioactivityResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
