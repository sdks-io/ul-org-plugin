from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .predicted_functional_use_response import PredictedFunctionalUseResponse, PredictedFunctionalUseResponseDict


class PredictedFunctionalUseFullSearchResponse(SdkBaseModel):
    """Search response wrapper for predicted functional use"""

    data: Optional[list[PredictedFunctionalUseResponse]] = UNSET
    """Predicted functional use records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""


class PredictedFunctionalUseFullSearchResponseDict(TypedDict):
    data: NotRequired[list[PredictedFunctionalUseResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
