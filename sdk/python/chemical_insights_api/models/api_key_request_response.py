from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class ApiKeyRequestResponse(SdkBaseModel):
    """Confirmation that an API key request was recorded. The key itself is never returned."""

    status: Optional[str] = UNSET
    """Status of the request."""

    message: Optional[str] = UNSET
    """Human-readable next step."""


class ApiKeyRequestResponseDict(TypedDict):
    status: NotRequired[str]
    message: NotRequired[str]
