from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class SampleSummaryDetailResponse(SdkBaseModel):
    """Sample summary detailed response with all available fields"""

    id: int
    """Unique identifier"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical identifier"""

    dtxsid: str
    """DSSTox substance identifier"""

    reported_chemical_name: OptionalNullable[str] = Field(default=UNSET, alias="reportedChemicalName")
    """Reported chemical name"""

    reported_casrn: OptionalNullable[str] = Field(default=UNSET, alias="reportedCasrn")
    """Reported CASRN"""

    reported_medium: OptionalNullable[str] = Field(default=UNSET, alias="reportedMedium")
    """Reported medium"""

    reported_species: OptionalNullable[str] = Field(default=UNSET, alias="reportedSpecies")
    """Reported species"""

    harmonized_medium: OptionalNullable[str] = Field(default=UNSET, alias="harmonizedMedium")
    """Harmonized medium classification"""

    detection_count: OptionalNullable[int] = Field(default=UNSET, alias="detectionCount")
    """Number of detections"""

    measurement_count: OptionalNullable[int] = Field(default=UNSET, alias="measurementCount")
    """Number of measurements"""

    full_source_name: OptionalNullable[str] = Field(default=UNSET, alias="fullSourceName")
    """Full source name"""

    short_source_name: OptionalNullable[str] = Field(default=UNSET, alias="shortSourceName")
    """Short source name"""

    source_description: OptionalNullable[str] = Field(default=UNSET, alias="sourceDescription")
    """Source description"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Export timestamp"""

    data_version: str = Field(alias="dataVersion")
    """Data version"""

    projection: Literal["detail"] = "detail"


class SampleSummaryDetailResponseDict(TypedDict):
    id: int
    cichem_id: str
    dtxsid: str
    reported_chemical_name: NotRequired[str | None]
    reported_casrn: NotRequired[str | None]
    reported_medium: NotRequired[str | None]
    reported_species: NotRequired[str | None]
    harmonized_medium: NotRequired[str | None]
    detection_count: NotRequired[int | None]
    measurement_count: NotRequired[int | None]
    full_source_name: NotRequired[str | None]
    short_source_name: NotRequired[str | None]
    source_description: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
    projection: Literal["detail"]
