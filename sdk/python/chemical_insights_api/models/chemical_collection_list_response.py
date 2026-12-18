from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .chemical_collection_catalog_full_response import (
    ChemicalCollectionCatalogFullResponse,
    ChemicalCollectionCatalogFullResponseDict,
)


class ChemicalCollectionListResponse(SdkBaseModel):
    """Keyset page of collections"""

    data: Optional[list[ChemicalCollectionCatalogFullResponse]] = UNSET
    """Records in this page"""

    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""

    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class ChemicalCollectionListResponseDict(TypedDict):
    data: NotRequired[list[ChemicalCollectionCatalogFullResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
