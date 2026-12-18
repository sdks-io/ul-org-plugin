from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..mc_summary_list_response import McSummaryListResponse, McSummaryListResponseDict
from ..mc_summary_navigator_mc_sum_med_ac50_search_response import (
    McSummaryNavigatorMcSumMedAc50SearchResponse,
    McSummaryNavigatorMcSumMedAc50SearchResponseDict,
)

McSummaryProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[McSummaryListResponse, Tag("list")]
        | Annotated[McSummaryNavigatorMcSumMedAc50SearchResponse, Tag("cipher-mc-sum-med-ac50")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Response for the mc bioactivity summary endpoint; the projection property selects the variant."""

McSummaryProjectionResponseDict: TypeAlias = (
    McSummaryListResponseDict | McSummaryNavigatorMcSumMedAc50SearchResponseDict
)
