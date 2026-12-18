from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class HelpContentResponse(SdkBaseModel):
    """A single UI help content record."""

    id: int
    """Primary key for the help content record."""

    lookup_key: OptionalNullable[str] = Field(default=UNSET, alias="lookupKey")
    """Unique key used by the frontend to resolve help content."""

    display_type: OptionalNullable[str] = Field(default=UNSET, alias="displayType")
    """Display type of the help content: tooltip or panel."""

    title: OptionalNullable[str] = UNSET
    """Title of the help content. Required for panel type; optional for tooltip."""

    content_source: OptionalNullable[str] = Field(default=UNSET, alias="contentSource")
    """Source of the content: static (markdown_text) or attribute (content_attribute)."""

    markdown_text: OptionalNullable[str] = Field(default=UNSET, alias="markdownText")
    """Static Markdown content when contentSource is static."""

    content_attribute: OptionalNullable[str] = Field(default=UNSET, alias="contentAttribute")
    """Attribute name from the current UI data object when contentSource is attribute."""

    update_date: OptionalNullable[RFC3339DateTime] = Field(default=UNSET, alias="updateDate")
    """Timestamp of the last update."""

    update_by: OptionalNullable[str] = Field(default=UNSET, alias="updateBy")
    """User or process that last updated the record."""


class HelpContentResponseDict(TypedDict):
    id: int
    lookup_key: NotRequired[str | None]
    display_type: NotRequired[str | None]
    title: NotRequired[str | None]
    content_source: NotRequired[str | None]
    markdown_text: NotRequired[str | None]
    content_attribute: NotRequired[str | None]
    update_date: NotRequired[RFC3339DateTime | None]
    update_by: NotRequired[str | None]
