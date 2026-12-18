from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..bioactivity_navigator_potency_details_search_response import (
    BioactivityNavigatorPotencyDetailsSearchResponse,
    BioactivityNavigatorPotencyDetailsSearchResponseDict,
)
from ..bioactivity_search_response import BioactivitySearchResponse, BioactivitySearchResponseDict

BioactivityProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[BioactivitySearchResponse, Tag("detail")]
        | Annotated[BioactivityNavigatorPotencyDetailsSearchResponse, Tag("cipher-potency-details")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Response for the bioactivity endpoint; the projection property selects the variant."""

BioactivityProjectionResponseDict: TypeAlias = (
    BioactivitySearchResponseDict | BioactivityNavigatorPotencyDetailsSearchResponseDict
)
