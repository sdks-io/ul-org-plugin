from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class LinkSpecResponse(SdkBaseModel):
    """A single active UI link specification."""

    link_key: Optional[str] = Field(default=UNSET, alias="linkKey")
    """Unique key used by the frontend to resolve link behavior."""

    link_type: Optional[str] = Field(default=UNSET, alias="linkType")
    """Type of link: FIXED_URL or ATTRIBUTE_TEMPLATE."""

    fixed_url: Optional[str] = Field(default=UNSET, alias="fixedUrl")
    """Static URL used when linkType is FIXED_URL."""

    url_template: Optional[str] = Field(default=UNSET, alias="urlTemplate")
    """URL template with a placeholder used when linkType is ATTRIBUTE_TEMPLATE."""

    replacement_attribute_name: Optional[str] = Field(default=UNSET, alias="replacementAttributeName")
    """Name of the attribute from the current UI data object substituted into the urlTemplate."""

    description: Optional[str] = UNSET
    """Human-readable description of what this link does."""


class LinkSpecResponseDict(TypedDict):
    link_key: NotRequired[str]
    link_type: NotRequired[str]
    fixed_url: NotRequired[str]
    url_template: NotRequired[str]
    replacement_attribute_name: NotRequired[str]
    description: NotRequired[str]
