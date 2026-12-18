from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .predicted_emission_detail_response import PredictedEmissionDetailResponse, PredictedEmissionDetailResponseDict


class PredictedEmissionListResponse(SdkBaseModel):
    """Keyset page of predicted emission records"""

    data: Optional[list[PredictedEmissionDetailResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class PredictedEmissionListResponseDict(TypedDict):
    data: NotRequired[list[PredictedEmissionDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
