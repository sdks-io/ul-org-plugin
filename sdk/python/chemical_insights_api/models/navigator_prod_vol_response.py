from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class NavigatorProdVolResponse(SdkBaseModel):
    """Cipher production volume response with formatted display fields"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical identifier"""

    reported_chemical_id: OptionalNullable[str] = Field(default=UNSET, alias="reportedChemicalId")
    """Reported chemical identifier"""

    country_region_type: OptionalNullable[str] = Field(default=UNSET, alias="countryRegionType")
    """Country/region type with formatted line breaks"""

    year: OptionalNullable[int] = UNSET
    """Year as integer"""

    kg_central: OptionalNullable[float] = Field(default=UNSET, alias="kgCentral")
    """Central amount normalized to kilograms"""

    kg_min: OptionalNullable[float] = Field(default=UNSET, alias="kgMin")
    """Minimum amount normalized to kilograms"""

    kg_max: OptionalNullable[float] = Field(default=UNSET, alias="kgMax")
    """Maximum amount normalized to kilograms"""

    hover_text: OptionalNullable[str] = Field(default=UNSET, alias="hoverText")
    """Formatted hover text with region, year, and volume details"""

    projection: Literal["cipher-prod-vol"] = "cipher-prod-vol"


class NavigatorProdVolResponseDict(TypedDict):
    cichem_id: str
    reported_chemical_id: NotRequired[str | None]
    country_region_type: NotRequired[str | None]
    year: NotRequired[int | None]
    kg_central: NotRequired[float | None]
    kg_min: NotRequired[float | None]
    kg_max: NotRequired[float | None]
    hover_text: NotRequired[str | None]
    projection: Literal["cipher-prod-vol"]
