from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class ProductionUseDetailResponse(SdkBaseModel):
    """Detailed response for production and use volume data with all available fields"""

    id: int
    """Production/use record ID"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical identifier"""

    dtxsid: str
    """DSSTox substance identifier"""

    reported_chemical_name: OptionalNullable[str] = Field(default=UNSET, alias="reportedChemicalName")
    """Reported chemical name"""

    reported_chemical_id: OptionalNullable[str] = Field(default=UNSET, alias="reportedChemicalId")
    """Reported chemical identifier from source"""

    volume_type: OptionalNullable[str] = Field(default=UNSET, alias="volumeType")
    """Volume type (e.g., production, use)"""

    reported_min_amount: OptionalNullable[float] = Field(default=UNSET, alias="reportedMinAmount")
    """Reported minimum amount"""

    reported_central_amount: OptionalNullable[float] = Field(default=UNSET, alias="reportedCentralAmount")
    """Reported central (typical) amount"""

    reported_max_amount: OptionalNullable[float] = Field(default=UNSET, alias="reportedMaxAmount")
    """Reported maximum amount"""

    units: OptionalNullable[str] = UNSET
    """Units of measurement"""

    country_region: OptionalNullable[str] = Field(default=UNSET, alias="countryRegion")
    """Country or region"""

    year: OptionalNullable[str] = UNSET
    """Reporting year"""

    central_is_bin_gm: OptionalNullable[int] = Field(default=UNSET, alias="centralIsBinGm")
    """Indicates if central value represents bin geometric mean (1=yes, 0=no)"""

    kg_max: OptionalNullable[float] = Field(default=UNSET, alias="kgMax")
    """Maximum amount normalized to kilograms"""

    kg_min: OptionalNullable[float] = Field(default=UNSET, alias="kgMin")
    """Minimum amount normalized to kilograms"""

    kg_central: OptionalNullable[float] = Field(default=UNSET, alias="kgCentral")
    """Central amount normalized to kilograms"""

    country_region_type: OptionalNullable[str] = Field(default=UNSET, alias="countryRegionType")
    """Country/region type classification"""

    source_name: OptionalNullable[str] = Field(default=UNSET, alias="sourceName")
    """Data source name"""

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


class ProductionUseDetailResponseDict(TypedDict):
    id: int
    cichem_id: str
    dtxsid: str
    reported_chemical_name: NotRequired[str | None]
    reported_chemical_id: NotRequired[str | None]
    volume_type: NotRequired[str | None]
    reported_min_amount: NotRequired[float | None]
    reported_central_amount: NotRequired[float | None]
    reported_max_amount: NotRequired[float | None]
    units: NotRequired[str | None]
    country_region: NotRequired[str | None]
    year: NotRequired[str | None]
    central_is_bin_gm: NotRequired[int | None]
    kg_max: NotRequired[float | None]
    kg_min: NotRequired[float | None]
    kg_central: NotRequired[float | None]
    country_region_type: NotRequired[str | None]
    source_name: NotRequired[str | None]
    short_name: NotRequired[str | None]
    source_type: NotRequired[str | None]
    description: NotRequired[str | None]
    link: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
    projection: Literal["detail"]
