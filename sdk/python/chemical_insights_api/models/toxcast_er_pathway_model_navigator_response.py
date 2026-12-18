from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class ToxcastErPathwayModelNavigatorResponse(SdkBaseModel):
    """Cipher projection of ToxCast ER pathway model, flattened for UI presentation"""

    model_type: OptionalNullable[str] = Field(default=UNSET, alias="modelType")
    """Type of model used"""

    model: OptionalNullable[str] = UNSET
    """Model name or identifier"""

    endpoint: OptionalNullable[str] = UNSET
    """Biological endpoint measured"""

    mode: OptionalNullable[str] = UNSET
    """Mode of action"""

    auc: OptionalNullable[float] = UNSET
    """Area under the curve for agonist activity"""

    auc_min95ci: OptionalNullable[float] = Field(default=UNSET, alias="aucMin95ci")
    """Minimum bound of the 95% confidence interval for AUC"""

    auc_max95ci: OptionalNullable[float] = Field(default=UNSET, alias="aucMax95ci")
    """Maximum bound of the 95% confidence interval for AUC"""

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

    projection: Literal["cipher-toxcast-er"] = "cipher-toxcast-er"


class ToxcastErPathwayModelNavigatorResponseDict(TypedDict):
    model_type: NotRequired[str | None]
    model: NotRequired[str | None]
    endpoint: NotRequired[str | None]
    mode: NotRequired[str | None]
    auc: NotRequired[float | None]
    auc_min95ci: NotRequired[float | None]
    auc_max95ci: NotRequired[float | None]
    doi: NotRequired[str | None]
    pmid: NotRequired[int | None]
    ref_name: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
    projection: Literal["cipher-toxcast-er"]
