from __future__ import annotations

from typing import Any, Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel


class ChemicalPropertyCipherChemPropsResponse(SdkBaseModel):
    """Aggregated chemical property values by property name for a cichem_id"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical identifier (cichem_id)"""

    property_name: OptionalNullable[str] = Field(default=UNSET, alias="propertyName")
    """Property name"""

    property_value: OptionalNullable[float] = Field(default=UNSET, alias="propertyValue")
    """Median property value for the property set"""

    units_std: OptionalNullable[str] = Field(default=UNSET, alias="unitsStd")
    """Units for the aggregated property value"""

    num_records: OptionalNullable[int] = Field(default=UNSET, alias="numRecords")
    """Total number of matching records in the grouped set"""

    description: OptionalNullable[str] = UNSET
    """Property description"""

    property_type: OptionalNullable[str] = Field(default=UNSET, alias="propertyType")
    """Whether the source values are empirical or predicted"""

    original_records: Optional[Any] = Field(default=UNSET, alias="originalRecords")
    """Original source records aggregated into one property bucket as a JSON array"""

    projection: Literal["cipher-chem-props"] = "cipher-chem-props"
    """Projection discriminator identifying this response variant"""


class ChemicalPropertyCipherChemPropsResponseDict(TypedDict):
    cichem_id: str
    property_name: NotRequired[str | None]
    property_value: NotRequired[float | None]
    units_std: NotRequired[str | None]
    num_records: NotRequired[int | None]
    description: NotRequired[str | None]
    property_type: NotRequired[str | None]
    original_records: NotRequired[Any]
    projection: Literal["cipher-chem-props"]
