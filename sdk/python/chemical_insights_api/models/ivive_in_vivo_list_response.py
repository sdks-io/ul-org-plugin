from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .ivive_in_vivo_full_response import IviveInVivoFullResponse, IviveInVivoFullResponseDict


class IviveInVivoListResponse(SdkBaseModel):
    """Keyset page of in vivo records"""

    data: Optional[list[IviveInVivoFullResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class IviveInVivoListResponseDict(TypedDict):
    data: NotRequired[list[IviveInVivoFullResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
