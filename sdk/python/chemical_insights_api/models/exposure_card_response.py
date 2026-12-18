from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class ExposureCardResponse(SdkBaseModel):
    """Exposure card summary row from the exposure cache"""

    display_order: Optional[int] = Field(default=UNSET, alias="displayOrder")
    """Display order for the fixed exposure card row"""

    source_data: Optional[str] = Field(default=UNSET, alias="sourceData")
    """Source data label for the exposure card row"""

    cichem_count: Optional[int] = Field(default=UNSET, alias="cichemCount")
    """Distinct CiChem identifier count"""

    total_count: Optional[int] = Field(default=UNSET, alias="totalCount")
    """Distinct CiChem identifier count across all exposure card sources"""


class ExposureCardResponseDict(TypedDict):
    display_order: NotRequired[int]
    source_data: NotRequired[str]
    cichem_count: NotRequired[int]
    total_count: NotRequired[int]
