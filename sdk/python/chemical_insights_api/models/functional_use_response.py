from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class FunctionalUseResponse(SdkBaseModel):
    """Functional use data for chemicals in CiExpo-Use"""

    id: int
    """Table primary key"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Registry of Chemicals Identifier"""

    reported_functional_use: OptionalNullable[str] = Field(default=UNSET, alias="reportedFunctionalUse")
    """Functional use as reported in source document"""

    function_category: OptionalNullable[str] = Field(default=UNSET, alias="functionCategory")
    """Chemical function category, either OECD harmonized category or custom harmonized category"""

    document_title: OptionalNullable[str] = Field(default=UNSET, alias="documentTitle")
    """Title of source document reporting functional use"""

    organization: OptionalNullable[str] = UNSET
    """Organization associated with source document"""

    document_type: OptionalNullable[str] = Field(default=UNSET, alias="documentType")
    """Type of source document"""

    document_date: OptionalNullable[str] = Field(default=UNSET, alias="documentDate")
    """Date of source document, if available"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""


class FunctionalUseResponseDict(TypedDict):
    id: int
    cichem_id: str
    reported_functional_use: NotRequired[str | None]
    function_category: NotRequired[str | None]
    document_title: NotRequired[str | None]
    organization: NotRequired[str | None]
    document_type: NotRequired[str | None]
    document_date: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
