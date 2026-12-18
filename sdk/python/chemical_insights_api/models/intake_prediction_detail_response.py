from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class IntakePredictionDetailResponse(SdkBaseModel):
    """Predicted exposures from the SEEM framework for chemicals (detail projection)"""

    id: int
    """Table primary key"""

    dtxsid: str
    """EPA DSSTox Substance Identifier"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Chemical Identifier"""

    in_seem_ad: OptionalNullable[bool] = Field(default=UNSET, alias="inSeemAd")
    """Chemical within SEEM domain"""

    p2_5: OptionalNullable[float] = UNSET
    """Lower (2.5 percentile) credible interval on median exposure prediction"""

    p50: OptionalNullable[float] = UNSET
    """Median exposure prediction"""

    p97_5: OptionalNullable[float] = UNSET
    """Upper (97.5 percentile) credible interval on median exposure prediction"""

    demographic: OptionalNullable[str] = UNSET
    """Cohort associated with prediction"""

    method: OptionalNullable[str] = UNSET
    """Exposure prediction method"""

    full_name: OptionalNullable[str] = Field(default=UNSET, alias="fullName")
    """Full name of exposure prediction method"""

    year: OptionalNullable[str] = UNSET
    """Year of publication"""

    reference: OptionalNullable[str] = UNSET
    """Publication associated with prediction"""

    doi: OptionalNullable[str] = UNSET
    """DOI of publication"""

    units: OptionalNullable[str] = UNSET
    """Metric units"""

    type_: OptionalNullable[str] = Field(default=UNSET, alias="type")
    """Type of exposure prediction"""

    method_demographic_percentile: OptionalNullable[float] = Field(default=UNSET, alias="methodDemographicPercentile")
    """Percentile of prediction for chemical within method and demographic"""

    method_demographic_rank: OptionalNullable[int] = Field(default=UNSET, alias="methodDemographicRank")
    """Rank of the exposure for the chemical within method and demographic"""

    high_seem: OptionalNullable[bool] = Field(default=UNSET, alias="highSeem")
    """Flag for a chemical with SEEM p97_5 > 0.1"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""

    projection: Literal["detail"] = "detail"


class IntakePredictionDetailResponseDict(TypedDict):
    id: int
    dtxsid: str
    cichem_id: str
    in_seem_ad: NotRequired[bool | None]
    p2_5: NotRequired[float | None]
    p50: NotRequired[float | None]
    p97_5: NotRequired[float | None]
    demographic: NotRequired[str | None]
    method: NotRequired[str | None]
    full_name: NotRequired[str | None]
    year: NotRequired[str | None]
    reference: NotRequired[str | None]
    doi: NotRequired[str | None]
    units: NotRequired[str | None]
    type_: NotRequired[str | None]
    method_demographic_percentile: NotRequired[float | None]
    method_demographic_rank: NotRequired[int | None]
    high_seem: NotRequired[bool | None]
    export_date: RFC3339DateTime
    data_version: str
    projection: Literal["detail"]
