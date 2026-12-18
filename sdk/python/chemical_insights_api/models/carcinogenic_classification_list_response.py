from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .carcinogenic_classification_response import (
    CarcinogenicClassificationResponse,
    CarcinogenicClassificationResponseDict,
)


class CarcinogenicClassificationListResponse(SdkBaseModel):
    """Keyset page of carcinogenic classification records"""

    data: Optional[list[CarcinogenicClassificationResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class CarcinogenicClassificationListResponseDict(TypedDict):
    data: NotRequired[list[CarcinogenicClassificationResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
