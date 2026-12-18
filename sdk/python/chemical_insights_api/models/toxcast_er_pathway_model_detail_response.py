from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class ToxcastErPathwayModelDetailResponse(SdkBaseModel):
    """Detail projection of ToxCast ER pathway model (all fields including threshold values and references)"""

    id: int
    """Unique identifier for the model record"""

    cichem_id: str = Field(alias="cichemId")
    """CIChem chemical identifier"""

    model_type: OptionalNullable[str] = Field(default=UNSET, alias="modelType")
    """Type of model used"""

    model: OptionalNullable[str] = UNSET
    """Model name or identifier"""

    endpoint: OptionalNullable[str] = UNSET
    """Biological endpoint measured"""

    mode: OptionalNullable[str] = UNSET
    """Mode of action"""

    auc_agonist: OptionalNullable[float] = Field(default=UNSET, alias="aucAgonist")
    """Area under the curve for agonist activity"""

    minbar: OptionalNullable[float] = UNSET
    """Minimum bar threshold"""

    maxbar: OptionalNullable[float] = UNSET
    """Maximum bar threshold"""

    doi: OptionalNullable[str] = UNSET
    """Digital Object Identifier for reference"""

    pmid: OptionalNullable[int] = UNSET
    """PubMed ID for reference"""

    ref_name: OptionalNullable[str] = Field(default=UNSET, alias="refName")
    """Reference name or citation"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date when data was exported"""

    data_version: str = Field(alias="dataVersion")
    """Version of the data"""

    projection: Literal["detail"] = "detail"


class ToxcastErPathwayModelDetailResponseDict(TypedDict):
    id: int
    cichem_id: str
    model_type: NotRequired[str | None]
    model: NotRequired[str | None]
    endpoint: NotRequired[str | None]
    mode: NotRequired[str | None]
    auc_agonist: NotRequired[float | None]
    minbar: NotRequired[float | None]
    maxbar: NotRequired[float | None]
    doi: NotRequired[str | None]
    pmid: NotRequired[int | None]
    ref_name: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
    projection: Literal["detail"]
