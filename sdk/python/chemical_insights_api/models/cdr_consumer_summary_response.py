from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class CdrConsumerSummaryResponse(SdkBaseModel):
    """Summary of commercial or consumer use categories in EPA CDR"""

    id: int
    """Table primary key"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Registry of Chemicals Identifier"""

    consumer_commercial_product_category: OptionalNullable[str] = Field(
        default=UNSET, alias="consumerCommercialProductCategory"
    )
    """Consumer or commercial product category in which chemical is used, as reported in EPA CDR"""

    num_facilities: OptionalNullable[int] = Field(default=UNSET, alias="numFacilities")
    """Number of CDR facilities reporting category"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""

    short_category: OptionalNullable[str] = Field(default=UNSET, alias="shortCategory")
    """Short category name"""


class CdrConsumerSummaryResponseDict(TypedDict):
    id: int
    cichem_id: str
    consumer_commercial_product_category: NotRequired[str | None]
    num_facilities: NotRequired[int | None]
    export_date: RFC3339DateTime
    data_version: str
    short_category: NotRequired[str | None]
