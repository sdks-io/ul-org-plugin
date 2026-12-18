from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class CarcinogenicClassificationResponse(SdkBaseModel):
    """Hazard carcinogenic classification record"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date when data was exported from database version"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Unique Chemical ID"""

    dtxsid: str
    """DSSTox generic substance ID"""

    source: OptionalNullable[str] = UNSET
    """The institution or group that the observation was taken from to insert into toxval"""

    exposure_route: OptionalNullable[str] = Field(default=UNSET, alias="exposureRoute")
    """The way in which the study group was exposed to the chemical being studied"""

    source_url: OptionalNullable[str] = Field(default=UNSET, alias="sourceUrl")
    """Web link to the source"""

    citation: OptionalNullable[str] = UNSET
    """TBD"""

    study_year: OptionalNullable[str] = Field(default=UNSET, alias="studyYear")
    """TBD"""

    report_year: OptionalNullable[str] = Field(default=UNSET, alias="reportYear")
    """TBD"""

    id: int
    """Autoincrement unique record identifier column"""

    carcinogenic_classification: OptionalNullable[str] = Field(default=UNSET, alias="carcinogenicClassification")
    """TBD"""


class CarcinogenicClassificationResponseDict(TypedDict):
    export_date: RFC3339DateTime
    data_version: str
    cichem_id: str
    dtxsid: str
    source: NotRequired[str | None]
    exposure_route: NotRequired[str | None]
    source_url: NotRequired[str | None]
    citation: NotRequired[str | None]
    study_year: NotRequired[str | None]
    report_year: NotRequired[str | None]
    id: int
    carcinogenic_classification: NotRequired[str | None]
