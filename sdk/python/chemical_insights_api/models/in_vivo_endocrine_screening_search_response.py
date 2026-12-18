from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .in_vivo_summary_projection_response import InVivoSummaryProjectionResponse, InVivoSummaryProjectionResponseDict


class InVivoEndocrineScreeningSearchResponse(SdkBaseModel):
    """Search response wrapper for in vivo summary endocrine-screening projection"""

    data: Optional[list[InVivoSummaryProjectionResponse]] = UNSET
    """In vivo summary projection records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""

    projection: Literal["in-vivo-endocrine-screening"] = "in-vivo-endocrine-screening"


class InVivoEndocrineScreeningSearchResponseDict(TypedDict):
    data: NotRequired[list[InVivoSummaryProjectionResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["in-vivo-endocrine-screening"]
