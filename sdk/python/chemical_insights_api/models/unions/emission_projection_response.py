from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..emission_detail_response import EmissionDetailResponse, EmissionDetailResponseDict
from ..navigator_emission_summary_response import NavigatorEmissionSummaryResponse, NavigatorEmissionSummaryResponseDict

EmissionProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[EmissionDetailResponse, Tag("detail")]
        | Annotated[NavigatorEmissionSummaryResponse, Tag("cipher-emission-summary")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Emission row for search by chemical ID (GET and batch POST); the projection property selects the variant."""

EmissionProjectionResponseDict: TypeAlias = EmissionDetailResponseDict | NavigatorEmissionSummaryResponseDict
