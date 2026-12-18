from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .mc_representative_sample_response import McRepresentativeSampleResponse, McRepresentativeSampleResponseDict


class McRepresentativeSampleSearchResponse(SdkBaseModel):
    """Search response wrapper for mc representative sample"""

    data: Optional[list[McRepresentativeSampleResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET
    projection: Literal["detail"] = "detail"


class McRepresentativeSampleSearchResponseDict(TypedDict):
    data: NotRequired[list[McRepresentativeSampleResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["detail"]
