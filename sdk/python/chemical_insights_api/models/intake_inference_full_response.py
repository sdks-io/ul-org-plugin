from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class IntakeInferenceFullResponse(SdkBaseModel):
    """Exposures inferred from biomonitoring"""

    id: int
    """Table primary key"""

    dtxsid: str
    """EPA DSSTox Substance Identifier"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Chemical Identifier"""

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

    demographic_percentile: OptionalNullable[float] = Field(default=UNSET, alias="demographicPercentile")
    """Percentile of inference for chemical within demographic"""

    demographic_rank: OptionalNullable[int] = Field(default=UNSET, alias="demographicRank")
    """Rank of the exposure for the chemical within demographic"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""


class IntakeInferenceFullResponseDict(TypedDict):
    id: int
    dtxsid: str
    cichem_id: str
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
    demographic_percentile: NotRequired[float | None]
    demographic_rank: NotRequired[int | None]
    export_date: RFC3339DateTime
    data_version: str
