from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class EmissionDetailResponse(SdkBaseModel):
    """Detailed response for emission data with all available fields"""

    id: int
    """Emission record ID"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical identifier"""

    dtxsid: str
    """DSSTox substance identifier"""

    reported_chemical_name: OptionalNullable[str] = Field(default=UNSET, alias="reportedChemicalName")
    """Reported chemical name"""

    reported_chemical_id: OptionalNullable[str] = Field(default=UNSET, alias="reportedChemicalId")
    """Reported chemical identifier from source"""

    compartment_activity: OptionalNullable[str] = Field(default=UNSET, alias="compartmentActivity")
    """Compartment and activity type"""

    reported_amount: OptionalNullable[float] = Field(default=UNSET, alias="reportedAmount")
    """Reported emission amount"""

    units: OptionalNullable[str] = UNSET
    """Units of measurement"""

    kg_amount: OptionalNullable[float] = Field(default=UNSET, alias="kgAmount")
    """Emission amount normalized to kilograms"""

    country_region: OptionalNullable[str] = Field(default=UNSET, alias="countryRegion")
    """Country or region"""

    year: OptionalNullable[str] = UNSET
    """Reporting year"""

    source_name: OptionalNullable[str] = Field(default=UNSET, alias="sourceName")
    """Data source name"""

    state_province: OptionalNullable[str] = Field(default=UNSET, alias="stateProvince")
    """State or province associated with the emission record"""

    short_name: OptionalNullable[str] = Field(default=UNSET, alias="shortName")
    """Short source name"""

    source_type: OptionalNullable[str] = Field(default=UNSET, alias="sourceType")
    """Source type classification"""

    description: OptionalNullable[str] = UNSET
    """Source description"""

    link: OptionalNullable[str] = UNSET
    """Source reference link"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Export date of the data"""

    data_version: str = Field(alias="dataVersion")
    """Data version"""

    projection: Literal["detail"] = "detail"


class EmissionDetailResponseDict(TypedDict):
    id: int
    cichem_id: str
    dtxsid: str
    reported_chemical_name: NotRequired[str | None]
    reported_chemical_id: NotRequired[str | None]
    compartment_activity: NotRequired[str | None]
    reported_amount: NotRequired[float | None]
    units: NotRequired[str | None]
    kg_amount: NotRequired[float | None]
    country_region: NotRequired[str | None]
    year: NotRequired[str | None]
    source_name: NotRequired[str | None]
    state_province: NotRequired[str | None]
    short_name: NotRequired[str | None]
    source_type: NotRequired[str | None]
    description: NotRequired[str | None]
    link: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
    projection: Literal["detail"]
