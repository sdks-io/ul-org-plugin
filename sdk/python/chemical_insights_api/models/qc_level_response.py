from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, SdkBaseModel


class QcLevelResponse(SdkBaseModel):
    """QC level metadata from CIIW Chemistry (cichem_views.mv_qc_levels)"""

    id: int
    """Data Platform surrogate key"""

    name: OptionalNullable[str] = UNSET
    """Name of QC level"""

    description: OptionalNullable[str] = UNSET
    """Description of QC level"""

    weight: OptionalNullable[float] = UNSET
    """Weight of QC level (higher weight = higher confidence)"""

    chemical_count: OptionalNullable[int] = Field(default=UNSET, alias="chemicalCount")
    """Number of chemicals assigned to this QC level"""

    export_date: Date = Field(alias="exportDate")
    """Date of export"""

    data_version: str = Field(alias="dataVersion")
    """Version of the data"""


class QcLevelResponseDict(TypedDict):
    id: int
    name: NotRequired[str | None]
    description: NotRequired[str | None]
    weight: NotRequired[float | None]
    chemical_count: NotRequired[int | None]
    export_date: Date
    data_version: str
