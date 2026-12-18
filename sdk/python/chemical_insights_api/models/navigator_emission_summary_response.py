from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class NavigatorEmissionSummaryResponse(SdkBaseModel):
    """Cipher emission summary with source, country/region grouping, and record count"""

    source: Optional[str] = UNSET
    """Source identifier"""

    country_region: Optional[str] = Field(default=UNSET, alias="countryRegion")
    """Country or region"""

    total_records: Optional[int] = Field(default=UNSET, alias="totalRecords")
    """Total number of records"""

    projection: Literal["cipher-emission-summary"] = "cipher-emission-summary"


class NavigatorEmissionSummaryResponseDict(TypedDict):
    source: NotRequired[str]
    country_region: NotRequired[str]
    total_records: NotRequired[int]
    projection: Literal["cipher-emission-summary"]
