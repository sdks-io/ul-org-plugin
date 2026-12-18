from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class PredictedEmissionDetailResponse(SdkBaseModel):
    """Detailed response for predicted emission data with all available fields"""

    id: int
    """Predicted emission record ID"""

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

    predicted_amount: OptionalNullable[float] = Field(default=UNSET, alias="predictedAmount")
    """Predicted emission amount"""

    units: OptionalNullable[str] = UNSET
    """Units of measurement"""

    predicted_amount_kg: OptionalNullable[float] = Field(default=UNSET, alias="predictedAmountKg")
    """Predicted emission amount normalized to kilograms"""

    country_region: OptionalNullable[str] = Field(default=UNSET, alias="countryRegion")
    """Country or region"""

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


class PredictedEmissionDetailResponseDict(TypedDict):
    id: int
    cichem_id: str
    dtxsid: str
    reported_chemical_name: NotRequired[str | None]
    reported_chemical_id: NotRequired[str | None]
    compartment_activity: NotRequired[str | None]
    predicted_amount: NotRequired[float | None]
    units: NotRequired[str | None]
    predicted_amount_kg: NotRequired[float | None]
    country_region: NotRequired[str | None]
    source_name: NotRequired[str | None]
    short_name: NotRequired[str | None]
    source_type: NotRequired[str | None]
    description: NotRequired[str | None]
    link: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
    projection: Literal["detail"]
