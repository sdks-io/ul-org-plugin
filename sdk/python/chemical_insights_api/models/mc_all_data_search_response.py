from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .mc_all_data_response import McAllDataResponse, McAllDataResponseDict


class McAllDataSearchResponse(SdkBaseModel):
    """Search response wrapper for mc all data"""

    data: Optional[list[McAllDataResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET


class McAllDataSearchResponseDict(TypedDict):
    data: NotRequired[list[McAllDataResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
