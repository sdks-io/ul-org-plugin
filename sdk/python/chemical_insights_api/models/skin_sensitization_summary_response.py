from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class SkinSensitizationSummaryResponse(SdkBaseModel):
    """Skin sensitization search result"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Unique Chemical ID"""

    species: OptionalNullable[str] = UNSET
    """Common name of the species"""

    source: OptionalNullable[str] = UNSET
    """The institution or group that the observation was taken from to insert into toxval"""


class SkinSensitizationSummaryResponseDict(TypedDict):
    cichem_id: str
    species: NotRequired[str | None]
    source: NotRequired[str | None]
