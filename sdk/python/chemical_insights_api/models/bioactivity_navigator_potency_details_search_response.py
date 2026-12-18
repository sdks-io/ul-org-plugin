from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .bioactivity_navigator_potency_details_response import (
    BioactivityNavigatorPotencyDetailsResponse,
    BioactivityNavigatorPotencyDetailsResponseDict,
)


class BioactivityNavigatorPotencyDetailsSearchResponse(SdkBaseModel):
    """Search result wrapper for the cipher-potency-details projection of bioactivity."""

    data: Optional[list[BioactivityNavigatorPotencyDetailsResponse]] = UNSET
    """Matching records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Suggested alternative search terms, empty when not applicable"""

    projection: Literal["cipher-potency-details"] = "cipher-potency-details"


class BioactivityNavigatorPotencyDetailsSearchResponseDict(TypedDict):
    data: NotRequired[list[BioactivityNavigatorPotencyDetailsResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["cipher-potency-details"]
