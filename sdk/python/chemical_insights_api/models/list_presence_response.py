from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class ListPresenceResponse(SdkBaseModel):
    """List presence data for chemicals in CiExpo-Use"""

    id: int
    """Table primary key"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Registry of Chemicals Identifier"""

    document_title: OptionalNullable[str] = Field(default=UNSET, alias="documentTitle")
    """Title of source document reporting functional use"""

    document_keywords: OptionalNullable[str] = Field(default=UNSET, alias="documentKeywords")
    """List presence keywords associated with chemical list in source document"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""

    document_type: OptionalNullable[str] = Field(default=UNSET, alias="documentType")
    """Document type"""

    organization: OptionalNullable[str] = UNSET
    """Organization"""

    document_date: OptionalNullable[str] = Field(default=UNSET, alias="documentDate")
    """Document date"""


class ListPresenceResponseDict(TypedDict):
    id: int
    cichem_id: str
    document_title: NotRequired[str | None]
    document_keywords: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
    document_type: NotRequired[str | None]
    organization: NotRequired[str | None]
    document_date: NotRequired[str | None]
