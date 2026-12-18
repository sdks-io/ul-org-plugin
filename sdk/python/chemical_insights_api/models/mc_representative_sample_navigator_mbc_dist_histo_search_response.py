from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .mc_representative_sample_navigator_mbc_dist_histo_response import (
    McRepresentativeSampleNavigatorMbcDistHistoResponse,
    McRepresentativeSampleNavigatorMbcDistHistoResponseDict,
)


class McRepresentativeSampleNavigatorMbcDistHistoSearchResponse(SdkBaseModel):
    """Search response wrapper for mc representative sample cipher-mbc-dist-histo projection"""

    data: Optional[list[McRepresentativeSampleNavigatorMbcDistHistoResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET
    projection: Literal["cipher-mbc-dist-histo"] = "cipher-mbc-dist-histo"


class McRepresentativeSampleNavigatorMbcDistHistoSearchResponseDict(TypedDict):
    data: NotRequired[list[McRepresentativeSampleNavigatorMbcDistHistoResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["cipher-mbc-dist-histo"]
