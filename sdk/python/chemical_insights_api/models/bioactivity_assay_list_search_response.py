from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .bioactivity_assay_list_response import BioactivityAssayListResponse, BioactivityAssayListResponseDict


class BioactivityAssayListSearchResponse(SdkBaseModel):
    """Search response wrapper for bioactivity-by-assay-list"""

    data: Optional[list[BioactivityAssayListResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET
    projection: Literal["detail"] = "detail"


class BioactivityAssayListSearchResponseDict(TypedDict):
    data: NotRequired[list[BioactivityAssayListResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["detail"]
