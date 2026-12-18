from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .sc_representative_sample_response import ScRepresentativeSampleResponse, ScRepresentativeSampleResponseDict


class ScRepresentativeSampleSearchResponse(SdkBaseModel):
    """Search response wrapper for sc representative sample"""

    data: Optional[list[ScRepresentativeSampleResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET


class ScRepresentativeSampleSearchResponseDict(TypedDict):
    data: NotRequired[list[ScRepresentativeSampleResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
