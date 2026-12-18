from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .httr_signature_detail_response import HttrSignatureDetailResponse, HttrSignatureDetailResponseDict


class HttrSignatureListResponse(SdkBaseModel):
    """Keyset page of HTTR signature records"""

    data: Optional[list[HttrSignatureDetailResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class HttrSignatureListResponseDict(TypedDict):
    data: NotRequired[list[HttrSignatureDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
