from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .mc_summary_navigator_mc_sum_med_ac50_response import (
    McSummaryNavigatorMcSumMedAc50Response,
    McSummaryNavigatorMcSumMedAc50ResponseDict,
)


class McSummaryNavigatorMcSumMedAc50SearchResponse(SdkBaseModel):
    """Search response wrapper for the cipher-mc-sum-med-ac50 projection of mc bioactivity summary"""

    data: Optional[list[McSummaryNavigatorMcSumMedAc50Response]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET
    projection: Literal["cipher-mc-sum-med-ac50"] = "cipher-mc-sum-med-ac50"


class McSummaryNavigatorMcSumMedAc50SearchResponseDict(TypedDict):
    data: NotRequired[list[McSummaryNavigatorMcSumMedAc50ResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["cipher-mc-sum-med-ac50"]
