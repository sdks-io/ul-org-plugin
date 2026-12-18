from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .htpp_pod_detail_response import HtppPodDetailResponse, HtppPodDetailResponseDict


class HtppPodListResponse(SdkBaseModel):
    """Keyset page of HTPP POD records"""

    data: Optional[list[HtppPodDetailResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class HtppPodListResponseDict(TypedDict):
    data: NotRequired[list[HtppPodDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
