from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .cdr_industrial_data_response import CdrIndustrialDataResponse, CdrIndustrialDataResponseDict


class CdrIndustrialDataListResponse(SdkBaseModel):
    """Keyset page of CDR industrial data records"""

    data: Optional[list[CdrIndustrialDataResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class CdrIndustrialDataListResponseDict(TypedDict):
    data: NotRequired[list[CdrIndustrialDataResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
