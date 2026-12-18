from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class OperaCerappComparaEndpointNavigatorResponse(SdkBaseModel):
    """Cipher projection of OPERA CERAPP/CoMPARA endpoint predictions (optimized for Navigator UI)"""

    model_type: OptionalNullable[str] = Field(default=UNSET, alias="modelType")
    """Model type"""

    model: OptionalNullable[str] = UNSET
    """Model name"""

    endpoint: OptionalNullable[str] = UNSET
    """Endpoint name"""

    mode: OptionalNullable[str] = UNSET
    """Mode"""

    prediction: OptionalNullable[int] = UNSET
    """Prediction value"""

    prediction_type: OptionalNullable[str] = Field(default=UNSET, alias="predictionType")
    """Prediction type"""

    ad_reliability: OptionalNullable[str] = Field(default=UNSET, alias="adReliability")
    """Applicability domain reliability"""

    ad_flag: OptionalNullable[bool] = Field(default=UNSET, alias="adFlag")
    """Applicability domain flag"""

    ad_index: OptionalNullable[float] = Field(default=UNSET, alias="adIndex")
    """Applicability domain index"""

    conf_index: OptionalNullable[float] = Field(default=UNSET, alias="confIndex")
    """Confidence index"""

    opera_version: OptionalNullable[str] = Field(default=UNSET, alias="operaVersion")
    """OPERA version"""

    cas_neighbors: OptionalNullable[list[str]] = Field(default=UNSET, alias="casNeighbors")
    """Array of CAS neighbor identifiers"""

    inchi_key_neighbors: OptionalNullable[list[str]] = Field(default=UNSET, alias="inchiKeyNeighbors")
    """Array of InChI key neighbor identifiers"""

    dtxsid_neighbors: OptionalNullable[list[str]] = Field(default=UNSET, alias="dtxsidNeighbors")
    """Array of DTXSID neighbor identifiers"""

    exp_neighbors: OptionalNullable[list[str]] = Field(default=UNSET, alias="expNeighbors")
    """Array of experimental neighbor values"""

    pred_neighbors: OptionalNullable[list[str]] = Field(default=UNSET, alias="predNeighbors")
    """Array of prediction neighbor values"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Data export date (ISO-8601 timestamp)"""

    data_version: str = Field(alias="dataVersion")
    """Data version"""

    projection: Literal["cipher-compara"] = "cipher-compara"


class OperaCerappComparaEndpointNavigatorResponseDict(TypedDict):
    model_type: NotRequired[str | None]
    model: NotRequired[str | None]
    endpoint: NotRequired[str | None]
    mode: NotRequired[str | None]
    prediction: NotRequired[int | None]
    prediction_type: NotRequired[str | None]
    ad_reliability: NotRequired[str | None]
    ad_flag: NotRequired[bool | None]
    ad_index: NotRequired[float | None]
    conf_index: NotRequired[float | None]
    opera_version: NotRequired[str | None]
    cas_neighbors: NotRequired[list[str] | None]
    inchi_key_neighbors: NotRequired[list[str] | None]
    dtxsid_neighbors: NotRequired[list[str] | None]
    exp_neighbors: NotRequired[list[str] | None]
    pred_neighbors: NotRequired[list[str] | None]
    export_date: RFC3339DateTime
    data_version: str
    projection: Literal["cipher-compara"]
