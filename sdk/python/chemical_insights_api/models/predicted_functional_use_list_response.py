from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .predicted_functional_use_response import PredictedFunctionalUseResponse, PredictedFunctionalUseResponseDict


class PredictedFunctionalUseListResponse(SdkBaseModel):
    """Keyset page of predicted functional use records"""

    data: Optional[list[PredictedFunctionalUseResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class PredictedFunctionalUseListResponseDict(TypedDict):
    data: NotRequired[list[PredictedFunctionalUseResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
