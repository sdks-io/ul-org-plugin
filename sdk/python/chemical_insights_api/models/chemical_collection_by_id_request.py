from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class ChemicalCollectionByIdRequest(SdkBaseModel):
    id: Optional[int] = UNSET


class ChemicalCollectionByIdRequestDict(TypedDict):
    id: NotRequired[int]
