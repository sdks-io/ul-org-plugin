from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .chemical_detail_full_response import ChemicalDetailFullResponse, ChemicalDetailFullResponseDict


class ChemicalDetailListResponse(SdkBaseModel):
    """Keyset page of chemical details"""

    data: Optional[list[ChemicalDetailFullResponse]] = UNSET
    """Records in this page"""

    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""

    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class ChemicalDetailListResponseDict(TypedDict):
    data: NotRequired[list[ChemicalDetailFullResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
