from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .skin_sensitization_summary_response import SkinSensitizationSummaryResponse, SkinSensitizationSummaryResponseDict


class SkinSensitizationListResponse(SdkBaseModel):
    """Keyset page of skin sensitization records"""

    data: Optional[list[SkinSensitizationSummaryResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class SkinSensitizationListResponseDict(TypedDict):
    data: NotRequired[list[SkinSensitizationSummaryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
