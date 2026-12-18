from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, SdkBaseModel


class IdentifierTypeResponse(SdkBaseModel):
    """Identifier type metadata from CIIW Chemistry (cichem_views.mv_identifier_types)"""

    id: int
    """Data Platform surrogate key"""

    name: OptionalNullable[str] = UNSET
    """Name of identifier type"""

    description: OptionalNullable[str] = UNSET
    """Description of identifier type"""

    url_template: OptionalNullable[str] = Field(default=UNSET, alias="urlTemplate")
    """F-string URL template for identifier hyperlinks"""

    sort_order: OptionalNullable[int] = Field(default=UNSET, alias="sortOrder")
    """Sort order for identifier types (ascending, lower first)"""

    export_date: Date = Field(alias="exportDate")
    """Date of export"""

    data_version: str = Field(alias="dataVersion")
    """Version of the data"""


class IdentifierTypeResponseDict(TypedDict):
    id: int
    name: NotRequired[str | None]
    description: NotRequired[str | None]
    url_template: NotRequired[str | None]
    sort_order: NotRequired[int | None]
    export_date: Date
    data_version: str
