from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .ivive_chemical_detail_response import IviveChemicalDetailResponse, IviveChemicalDetailResponseDict


class IviveChemicalListResponse(SdkBaseModel):
    """Keyset page of IVIVE chemical property records"""

    data: Optional[list[IviveChemicalDetailResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class IviveChemicalListResponseDict(TypedDict):
    data: NotRequired[list[IviveChemicalDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
