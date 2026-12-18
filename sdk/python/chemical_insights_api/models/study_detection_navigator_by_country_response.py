from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class StudyDetectionNavigatorByCountryResponse(SdkBaseModel):
    """Study detections aggregated by country and medium for Navigator group population analysis"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical identifier"""

    harmonized_medium: OptionalNullable[str] = Field(default=UNSET, alias="harmonizedMedium")
    """Harmonized medium classification"""

    country: OptionalNullable[str] = UNSET
    """Country name for grouping"""

    n_studies: OptionalNullable[int] = Field(default=UNSET, alias="nStudies")
    """Count of distinct studies"""

    projection: Literal["cipher-grp-pop-by-country"] = "cipher-grp-pop-by-country"


class StudyDetectionNavigatorByCountryResponseDict(TypedDict):
    cichem_id: str
    harmonized_medium: NotRequired[str | None]
    country: NotRequired[str | None]
    n_studies: NotRequired[int | None]
    projection: Literal["cipher-grp-pop-by-country"]
