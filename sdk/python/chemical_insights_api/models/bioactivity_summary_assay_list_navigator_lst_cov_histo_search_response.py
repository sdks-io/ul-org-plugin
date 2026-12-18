from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .bioactivity_summary_assay_list_navigator_lst_cov_histo_response import (
    BioactivitySummaryAssayListNavigatorLstCovHistoResponse,
    BioactivitySummaryAssayListNavigatorLstCovHistoResponseDict,
)


class BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse(SdkBaseModel):
    """Search response wrapper for the cipher-lst-cov-histo projection of bioactivity summary by assay list"""

    data: Optional[list[BioactivitySummaryAssayListNavigatorLstCovHistoResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET
    projection: Literal["cipher-lst-cov-histo"] = "cipher-lst-cov-histo"


class BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseDict(TypedDict):
    data: NotRequired[list[BioactivitySummaryAssayListNavigatorLstCovHistoResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["cipher-lst-cov-histo"]
