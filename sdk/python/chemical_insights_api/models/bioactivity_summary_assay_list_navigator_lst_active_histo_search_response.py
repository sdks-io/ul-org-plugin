from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .bioactivity_summary_assay_list_navigator_lst_active_histo_response import (
    BioactivitySummaryAssayListNavigatorLstActiveHistoResponse,
    BioactivitySummaryAssayListNavigatorLstActiveHistoResponseDict,
)


class BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse(SdkBaseModel):
    """Search response wrapper for the cipher-lst-active-histo projection of bioactivity summary by assay list"""

    data: Optional[list[BioactivitySummaryAssayListNavigatorLstActiveHistoResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET
    projection: Literal["cipher-lst-active-histo"] = "cipher-lst-active-histo"


class BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseDict(TypedDict):
    data: NotRequired[list[BioactivitySummaryAssayListNavigatorLstActiveHistoResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["cipher-lst-active-histo"]
