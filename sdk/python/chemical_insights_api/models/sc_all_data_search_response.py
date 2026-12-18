from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .sc_all_data_response import ScAllDataResponse, ScAllDataResponseDict


class ScAllDataSearchResponse(SdkBaseModel):
    """Search response wrapper for sc all data"""

    data: Optional[list[ScAllDataResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET


class ScAllDataSearchResponseDict(TypedDict):
    data: NotRequired[list[ScAllDataResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
