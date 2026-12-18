from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class CdrIndustrialSummaryResponse(SdkBaseModel):
    """Summary of industrial use North American Industry Classification System categories in EPA CDR"""

    id: int
    """Table primary key"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Registry of Chemicals Identifier"""

    naics: OptionalNullable[str] = UNSET
    """NAICS code associated with chemical use in industrial processing, as reported in EPA CDR"""

    num_facilities: OptionalNullable[int] = Field(default=UNSET, alias="numFacilities")
    """Number of CDR facilities reporting category"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""

    short_category: OptionalNullable[str] = Field(default=UNSET, alias="shortCategory")
    """Short category name"""


class CdrIndustrialSummaryResponseDict(TypedDict):
    id: int
    cichem_id: str
    naics: NotRequired[str | None]
    num_facilities: NotRequired[int | None]
    export_date: RFC3339DateTime
    data_version: str
    short_category: NotRequired[str | None]
