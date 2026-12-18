from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .bioactivity_summary_cipher_assay_summary_response import (
    BioactivitySummaryCipherAssaySummaryResponse,
    BioactivitySummaryCipherAssaySummaryResponseDict,
)


class BioactivitySummaryCipherAssaySummarySearchResponse(SdkBaseModel):
    """Search response wrapper for the cipher-assay-summary projection"""

    data: Optional[list[BioactivitySummaryCipherAssaySummaryResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET
    projection: Literal["cipher-assay-summary"] = "cipher-assay-summary"


class BioactivitySummaryCipherAssaySummarySearchResponseDict(TypedDict):
    data: NotRequired[list[BioactivitySummaryCipherAssaySummaryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["cipher-assay-summary"]
