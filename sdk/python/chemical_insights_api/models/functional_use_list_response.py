from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .functional_use_response import FunctionalUseResponse, FunctionalUseResponseDict


class FunctionalUseListResponse(SdkBaseModel):
    """Keyset page of functional use records"""

    data: Optional[list[FunctionalUseResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class FunctionalUseListResponseDict(TypedDict):
    data: NotRequired[list[FunctionalUseResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
