from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class PucDefinitionDetailResponse(SdkBaseModel):
    id: int
    """Table primary key"""

    puc_kind: OptionalNullable[str] = Field(default=UNSET, alias="pucKind")
    """Product use category kind (e.g., formulation, article, occupation)"""

    general_category: OptionalNullable[str] = Field(default=UNSET, alias="generalCategory")
    """Product use category general category"""

    product_family: OptionalNullable[str] = Field(default=UNSET, alias="productFamily")
    """Product Use category product family"""

    product_type: OptionalNullable[str] = Field(default=UNSET, alias="productType")
    """Product use category product type"""

    puc_definition: OptionalNullable[str] = Field(default=UNSET, alias="pucDefinition")
    """Product Use Category definition"""

    puc_short: OptionalNullable[str] = Field(default=UNSET, alias="pucShort")
    """Short name for product use category"""

    puc_combined: OptionalNullable[str] = Field(default=UNSET, alias="pucCombined")
    """Combined name for product use category"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""


class PucDefinitionDetailResponseDict(TypedDict):
    id: int
    puc_kind: NotRequired[str | None]
    general_category: NotRequired[str | None]
    product_family: NotRequired[str | None]
    product_type: NotRequired[str | None]
    puc_definition: NotRequired[str | None]
    puc_short: NotRequired[str | None]
    puc_combined: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
