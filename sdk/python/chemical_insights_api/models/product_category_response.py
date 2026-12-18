from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class ProductCategoryResponse(SdkBaseModel):
    """Summary of product category occurrence in CiExpo-Use"""

    id: int
    """Table primary key"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Chemical Identifier"""

    dtxsid: str
    """EPA DSSTox Substance Identifier"""

    puc_kind: OptionalNullable[str] = Field(default=UNSET, alias="pucKind")
    """Product use category kind (e.g., formulation, article, occupation)"""

    general_category: OptionalNullable[str] = Field(default=UNSET, alias="generalCategory")
    """Product use category general category"""

    product_family: OptionalNullable[str] = Field(default=UNSET, alias="productFamily")
    """Product Use category product family"""

    product_type: OptionalNullable[str] = Field(default=UNSET, alias="productType")
    """Product use category product type"""

    num_products: OptionalNullable[int] = Field(default=UNSET, alias="numProducts")
    """Number of products"""

    num_prods_auto: OptionalNullable[int] = Field(default=UNSET, alias="numProdsAuto")
    """Number of Products Auto-assigned"""

    puc_short: OptionalNullable[str] = Field(default=UNSET, alias="pucShort")
    """Short name for product use category"""

    puc_combined: OptionalNullable[str] = Field(default=UNSET, alias="pucCombined")
    """Combined name for product use category"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""


class ProductCategoryResponseDict(TypedDict):
    id: int
    cichem_id: str
    dtxsid: str
    puc_kind: NotRequired[str | None]
    general_category: NotRequired[str | None]
    product_family: NotRequired[str | None]
    product_type: NotRequired[str | None]
    num_products: NotRequired[int | None]
    num_prods_auto: NotRequired[int | None]
    puc_short: NotRequired[str | None]
    puc_combined: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
