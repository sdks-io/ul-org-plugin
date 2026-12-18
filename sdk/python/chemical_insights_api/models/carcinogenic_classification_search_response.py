from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .carcinogenic_classification_response import (
    CarcinogenicClassificationResponse,
    CarcinogenicClassificationResponseDict,
)


class CarcinogenicClassificationSearchResponse(SdkBaseModel):
    """Search response wrapper for carcinogenic classification"""

    data: Optional[list[CarcinogenicClassificationResponse]] = UNSET
    """Carcinogenic classification search results"""

    total: Optional[int] = UNSET
    """Total number of results"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""


class CarcinogenicClassificationSearchResponseDict(TypedDict):
    data: NotRequired[list[CarcinogenicClassificationResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
