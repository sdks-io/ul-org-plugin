from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .chemical_search_standard_response import ChemicalSearchStandardResponse, ChemicalSearchStandardResponseDict


class ChemicalSearchStandardSearchResponse(SdkBaseModel):
    """Search response wrapper for chemical search standard projection"""

    data: Optional[list[ChemicalSearchStandardResponse]] = UNSET
    """Chemical search records"""

    total: Optional[int] = UNSET
    """Total number of records returned"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values (populated only when no records are found)"""

    messages: Optional[list[str]] = UNSET
    """Informational messages explaining why no records matched (populated only when no records are found)"""


class ChemicalSearchStandardSearchResponseDict(TypedDict):
    data: NotRequired[list[ChemicalSearchStandardResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    messages: NotRequired[list[str]]
