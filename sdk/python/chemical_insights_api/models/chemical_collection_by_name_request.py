from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class ChemicalCollectionByNameRequest(SdkBaseModel):
    name: Optional[str] = UNSET


class ChemicalCollectionByNameRequestDict(TypedDict):
    name: NotRequired[str]
