from __future__ import annotations

from typing import Any, Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, RFC3339DateTime, SdkBaseModel


class ChemicalPropertyDetailResponse(SdkBaseModel):
    """Detail projection of chemical properties using the current v1 schema"""

    id: int
    """Internal record identifier"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical identifier (cichem_id)"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Data export date (ISO-8601 timestamp)"""

    data_version: str = Field(alias="dataVersion")
    """Data version"""

    value_std: OptionalNullable[float] = Field(default=UNSET, alias="valueStd")
    """Standardized property value"""

    units_std: OptionalNullable[str] = Field(default=UNSET, alias="unitsStd")
    """Standard units for value_std"""

    original_value: OptionalNullable[float] = Field(default=UNSET, alias="originalValue")
    """Numeric property value before unit standardization"""

    original_units: OptionalNullable[str] = Field(default=UNSET, alias="originalUnits")
    """Units reported by the source"""

    details: Optional[Any] = UNSET
    """Record-level metadata as JSON; structure varies by source"""

    source_name: OptionalNullable[str] = Field(default=UNSET, alias="sourceName")
    """Source name for the record"""

    source_text: OptionalNullable[str] = Field(default=UNSET, alias="sourceText")
    """Full citation or reference text for the source"""

    url: OptionalNullable[str] = UNSET
    """URL associated with the source"""

    empirical: OptionalNullable[bool] = UNSET
    """Whether the record is empirical/measured"""

    property_name: OptionalNullable[str] = Field(default=UNSET, alias="propertyName")
    """Name of the property"""

    description: OptionalNullable[str] = UNSET
    """Description of the property"""

    qc_level: OptionalNullable[str] = Field(default=UNSET, alias="qcLevel")
    """QC level for the record"""

    qc_description: OptionalNullable[str] = Field(default=UNSET, alias="qcDescription")
    """QC level description"""

    projection: Literal["detail"] = "detail"
    """Projection discriminator identifying this response variant"""


class ChemicalPropertyDetailResponseDict(TypedDict):
    id: int
    cichem_id: str
    export_date: RFC3339DateTime
    data_version: str
    value_std: NotRequired[float | None]
    units_std: NotRequired[str | None]
    original_value: NotRequired[float | None]
    original_units: NotRequired[str | None]
    details: NotRequired[Any]
    source_name: NotRequired[str | None]
    source_text: NotRequired[str | None]
    url: NotRequired[str | None]
    empirical: NotRequired[bool | None]
    property_name: NotRequired[str | None]
    description: NotRequired[str | None]
    qc_level: NotRequired[str | None]
    qc_description: NotRequired[str | None]
    projection: Literal["detail"]
