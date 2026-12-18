from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .chemical_property_detail_response import ChemicalPropertyDetailResponse, ChemicalPropertyDetailResponseDict


class ChemicalPropertyListResponse(SdkBaseModel):
    """Keyset page of raw chemical properties"""

    data: Optional[list[ChemicalPropertyDetailResponse]] = UNSET
    """Records in this page"""

    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""

    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class ChemicalPropertyListResponseDict(TypedDict):
    data: NotRequired[list[ChemicalPropertyDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
