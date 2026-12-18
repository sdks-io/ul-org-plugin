from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..navigator_emission_summary_response import NavigatorEmissionSummaryResponse, NavigatorEmissionSummaryResponseDict
from ..predicted_emission_detail_response import PredictedEmissionDetailResponse, PredictedEmissionDetailResponseDict

PredictedEmissionProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[PredictedEmissionDetailResponse, Tag("detail")]
        | Annotated[NavigatorEmissionSummaryResponse, Tag("cipher-emission-summary")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Predicted emission row for GET search by chemical ID; the projection property selects the variant."""

PredictedEmissionProjectionResponseDict: TypeAlias = (
    PredictedEmissionDetailResponseDict | NavigatorEmissionSummaryResponseDict
)
