from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .production_use_detail_response import ProductionUseDetailResponse, ProductionUseDetailResponseDict


class ProductionUseListResponse(SdkBaseModel):
    """Keyset page of production use records"""

    data: Optional[list[ProductionUseDetailResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class ProductionUseListResponseDict(TypedDict):
    data: NotRequired[list[ProductionUseDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
