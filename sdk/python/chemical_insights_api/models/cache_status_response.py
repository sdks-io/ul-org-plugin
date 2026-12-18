from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, RFC3339DateTime, SdkBaseModel
from .enums.status import StatusOrStr


class CacheStatusResponse(SdkBaseModel):
    """Status summary for an exposure cache"""

    cache_name: Optional[str] = Field(default=UNSET, alias="cacheName")
    """Cache bean name"""

    status: Optional[StatusOrStr] = UNSET
    """Current cache status"""

    last_refreshed: Optional[RFC3339DateTime] = Field(default=UNSET, alias="lastRefreshed")
    """Timestamp of the last successful refresh"""


class CacheStatusResponseDict(TypedDict):
    cache_name: NotRequired[str]
    status: NotRequired[StatusOrStr]
    last_refreshed: NotRequired[RFC3339DateTime]
