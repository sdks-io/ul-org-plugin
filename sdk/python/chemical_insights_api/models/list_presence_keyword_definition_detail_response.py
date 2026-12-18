from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class ListPresenceKeywordDefinitionDetailResponse(SdkBaseModel):
    id: int
    """Table primary key"""

    list_presence_keyword: OptionalNullable[str] = Field(default=UNSET, alias="listPresenceKeyword")
    """List Presence Keyword"""

    list_presence_keyword_definition: OptionalNullable[str] = Field(
        default=UNSET, alias="listPresenceKeywordDefinition"
    )
    """List Presence Keyword definition"""

    list_presence_keyword_kind: OptionalNullable[str] = Field(default=UNSET, alias="listPresenceKeywordKind")
    """List Presence Keyword kind"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""


class ListPresenceKeywordDefinitionDetailResponseDict(TypedDict):
    id: int
    list_presence_keyword: NotRequired[str | None]
    list_presence_keyword_definition: NotRequired[str | None]
    list_presence_keyword_kind: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
