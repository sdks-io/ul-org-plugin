from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class StudyDetectionDetailResponse(SdkBaseModel):
    """Study detection detailed response with all available fields including location, detection limits, and
    references"""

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

    reported_population: OptionalNullable[str] = Field(default=UNSET, alias="reportedPopulation")
    """Reported population"""

    reported_subpopulation: OptionalNullable[str] = Field(default=UNSET, alias="reportedSubpopulation")
    """Reported subpopulation"""

    harmonized_medium: OptionalNullable[str] = Field(default=UNSET, alias="harmonizedMedium")
    """Harmonized medium classification"""

    chemical_studygroup_id: OptionalNullable[str] = Field(default=UNSET, alias="chemicalStudygroupId")
    """Chemical study group identifier"""

    reported_statistic: OptionalNullable[str] = Field(default=UNSET, alias="reportedStatistic")
    """Reported statistic type"""

    reported_result: OptionalNullable[str] = Field(default=UNSET, alias="reportedResult")
    """Reported result value"""

    reported_units: OptionalNullable[str] = Field(default=UNSET, alias="reportedUnits")
    """Reported units"""

    reported_dates: OptionalNullable[str] = Field(default=UNSET, alias="reportedDates")
    """Reported dates"""

    years: OptionalNullable[str] = UNSET
    """Study years"""

    cleaned_units: OptionalNullable[str] = Field(default=UNSET, alias="cleanedUnits")
    """Cleaned/standardized units"""

    loq: OptionalNullable[str] = UNSET
    """Limit of quantification"""

    lod: OptionalNullable[str] = UNSET
    """Limit of detection"""

    reported_n: OptionalNullable[int] = Field(default=UNSET, alias="reportedN")
    """Sample size"""

    reported_num_detects: OptionalNullable[int] = Field(default=UNSET, alias="reportedNumDetects")
    """Number of detections"""

    reported_detect_rate: OptionalNullable[str] = Field(default=UNSET, alias="reportedDetectRate")
    """Detection rate"""

    detect_note: OptionalNullable[str] = Field(default=UNSET, alias="detectNote")
    """Detection note"""

    detected: OptionalNullable[int] = UNSET
    """Detection flag (0=not detected, 1=detected)"""

    reported_location: OptionalNullable[str] = Field(default=UNSET, alias="reportedLocation")
    """Reported location"""

    country: OptionalNullable[str] = UNSET
    """Country"""

    state_or_province: OptionalNullable[str] = Field(default=UNSET, alias="stateOrProvince")
    """State or province"""

    reported_reference: OptionalNullable[str] = Field(default=UNSET, alias="reportedReference")
    """Reported reference"""

    reported_link: OptionalNullable[str] = Field(default=UNSET, alias="reportedLink")
    """Reported link/URL"""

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


class StudyDetectionDetailResponseDict(TypedDict):
    id: int
    cichem_id: str
    dtxsid: str
    reported_chemical_name: NotRequired[str | None]
    reported_casrn: NotRequired[str | None]
    reported_medium: NotRequired[str | None]
    reported_species: NotRequired[str | None]
    reported_population: NotRequired[str | None]
    reported_subpopulation: NotRequired[str | None]
    harmonized_medium: NotRequired[str | None]
    chemical_studygroup_id: NotRequired[str | None]
    reported_statistic: NotRequired[str | None]
    reported_result: NotRequired[str | None]
    reported_units: NotRequired[str | None]
    reported_dates: NotRequired[str | None]
    years: NotRequired[str | None]
    cleaned_units: NotRequired[str | None]
    loq: NotRequired[str | None]
    lod: NotRequired[str | None]
    reported_n: NotRequired[int | None]
    reported_num_detects: NotRequired[int | None]
    reported_detect_rate: NotRequired[str | None]
    detect_note: NotRequired[str | None]
    detected: NotRequired[int | None]
    reported_location: NotRequired[str | None]
    country: NotRequired[str | None]
    state_or_province: NotRequired[str | None]
    reported_reference: NotRequired[str | None]
    reported_link: NotRequired[str | None]
    full_source_name: NotRequired[str | None]
    short_source_name: NotRequired[str | None]
    source_description: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
    projection: Literal["detail"]
