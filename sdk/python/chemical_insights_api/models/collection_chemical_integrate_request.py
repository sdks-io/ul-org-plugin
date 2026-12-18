from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class CollectionChemicalIntegrateRequest(SdkBaseModel):
    """Collection groups to combine using union within each group and intersection across groups"""

    collections: Optional[list[list[int]]] = UNSET
    """Up to three collection groups, with at most five collection_id values per group. Empty groups are ignored."""


class CollectionChemicalIntegrateRequestDict(TypedDict):
    collections: NotRequired[list[list[int]]]
