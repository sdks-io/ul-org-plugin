from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .chemical_detail_full_response import ChemicalDetailFullResponse, ChemicalDetailFullResponseDict


class ChemicalDetailLookupResponse(SdkBaseModel):
    """Lookup response wrapper for chemical details"""

    data: Optional[list[ChemicalDetailFullResponse]] = UNSET
    """Chemical details records"""

    total: Optional[int] = UNSET
    """Total number of records returned"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""


class ChemicalDetailLookupResponseDict(TypedDict):
    data: NotRequired[list[ChemicalDetailFullResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
