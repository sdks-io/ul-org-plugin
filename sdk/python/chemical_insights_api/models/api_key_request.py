from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class ApiKeyRequest(SdkBaseModel):
    """Request body for asking for an API key."""

    email: Optional[str] = UNSET
    """Contact email address. Only one request is accepted per email address. Maximum 100 characters."""

    name: Optional[str] = UNSET
    """Requester name. Maximum 100 characters."""

    organization: Optional[str] = UNSET
    """Requester organization. Maximum 100 characters."""


class ApiKeyRequestDict(TypedDict):
    email: NotRequired[str]
    name: NotRequired[str]
    organization: NotRequired[str]
