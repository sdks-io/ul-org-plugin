from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .bioactivity_summary_navigator_ta_exec_sum_response import (
    BioactivitySummaryNavigatorTaExecSumResponse,
    BioactivitySummaryNavigatorTaExecSumResponseDict,
)


class BioactivitySummaryNavigatorTaExecSumSearchResponse(SdkBaseModel):
    """Search response wrapper for bioactivity-summary cipher-ta-exec-sum projection"""

    data: Optional[list[BioactivitySummaryNavigatorTaExecSumResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET
    projection: Literal["cipher-ta-exec-sum"] = "cipher-ta-exec-sum"


class BioactivitySummaryNavigatorTaExecSumSearchResponseDict(TypedDict):
    data: NotRequired[list[BioactivitySummaryNavigatorTaExecSumResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["cipher-ta-exec-sum"]
