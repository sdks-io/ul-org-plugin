from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .intake_prediction_detail_response import IntakePredictionDetailResponse, IntakePredictionDetailResponseDict


class IntakePredictionListResponse(SdkBaseModel):
    """Keyset page of exposure predictions"""

    data: Optional[list[IntakePredictionDetailResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""

    projection: Literal["full"] = "full"


class IntakePredictionListResponseDict(TypedDict):
    data: NotRequired[list[IntakePredictionDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
    projection: Literal["full"]
