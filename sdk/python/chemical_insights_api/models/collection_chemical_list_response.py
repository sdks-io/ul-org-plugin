from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .collection_chemical_full_response import CollectionChemicalFullResponse, CollectionChemicalFullResponseDict


class CollectionChemicalListResponse(SdkBaseModel):
    """Keyset page of collection-chemical links"""

    data: Optional[list[CollectionChemicalFullResponse]] = UNSET
    """Records in this page"""

    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""

    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class CollectionChemicalListResponseDict(TypedDict):
    data: NotRequired[list[CollectionChemicalFullResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
