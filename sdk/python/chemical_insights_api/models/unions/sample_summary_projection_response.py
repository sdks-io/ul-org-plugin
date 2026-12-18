from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..sample_summary_detail_response import SampleSummaryDetailResponse, SampleSummaryDetailResponseDict
from ..sample_summary_navigator_plot_response import (
    SampleSummaryNavigatorPlotResponse,
    SampleSummaryNavigatorPlotResponseDict,
)

SampleSummaryProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[SampleSummaryDetailResponse, Tag("detail")]
        | Annotated[SampleSummaryNavigatorPlotResponse, Tag("cipher-smpl-smry-plot")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Sample summary row search by CiChem ID; the projection property selects the variant."""

SampleSummaryProjectionResponseDict: TypeAlias = (
    SampleSummaryDetailResponseDict | SampleSummaryNavigatorPlotResponseDict
)
