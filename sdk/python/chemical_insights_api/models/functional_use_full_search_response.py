from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .functional_use_response import FunctionalUseResponse, FunctionalUseResponseDict


class FunctionalUseFullSearchResponse(SdkBaseModel):
    """Search response wrapper for functional use"""

    data: Optional[list[FunctionalUseResponse]] = UNSET
    """Functional use records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""


class FunctionalUseFullSearchResponseDict(TypedDict):
    data: NotRequired[list[FunctionalUseResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
