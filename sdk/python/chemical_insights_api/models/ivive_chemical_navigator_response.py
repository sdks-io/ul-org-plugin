from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, SdkBaseModel


class IviveChemicalNavigatorResponse(SdkBaseModel):
    """IVIVE chemicals Cipher projection with display-formatted values for UI consumption"""

    id: int
    """Surrogate row identifier for the materialized view."""

    cichem_id: str = Field(alias="cichemId")
    """Internal chemical identifier used by Chemical Insights."""

    chemprop_property: OptionalNullable[str] = Field(default=UNSET, alias="chempropProperty")
    """Name of the physico-chemical property (e.g. molecular weight, logP, pKa)."""

    chemprop_value: OptionalNullable[str] = Field(default=UNSET, alias="chempropValue")
    """Value of the physico-chemical property."""

    export_date: Date = Field(alias="exportDate")
    """Date this materialized view was refreshed/exported."""

    data_version: str = Field(alias="dataVersion")
    """Semantic version of the data contract for this materialized view."""

    display_value: OptionalNullable[str] = Field(default=UNSET, alias="displayValue")
    """Display-formatted value with business logic applied for UI rendering. Format varies by property: logP shows
    'logP: {value}', logHenry includes volatility classification, plasmaIonization shows capitalized value with pH
    suffix, pKa fields show equilibria or absence message, logD74 and logMA have descriptive prefixes. Returns null for
    unrecognized properties."""

    projection: Literal["cipher-ivive-chemicals"] = "cipher-ivive-chemicals"


class IviveChemicalNavigatorResponseDict(TypedDict):
    id: int
    cichem_id: str
    chemprop_property: NotRequired[str | None]
    chemprop_value: NotRequired[str | None]
    export_date: Date
    data_version: str
    display_value: NotRequired[str | None]
    projection: Literal["cipher-ivive-chemicals"]
