from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .opera_cerapp_compara_endpoint_detail_response import (
    OperaCerappComparaEndpointDetailResponse,
    OperaCerappComparaEndpointDetailResponseDict,
)


class OperaCerappComparaEndpointListResponse(SdkBaseModel):
    """Keyset page of OperaCerappComparaEndpoint records"""

    data: Optional[list[OperaCerappComparaEndpointDetailResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class OperaCerappComparaEndpointListResponseDict(TypedDict):
    data: NotRequired[list[OperaCerappComparaEndpointDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
