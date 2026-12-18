from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class ProductCompositionResponse(SdkBaseModel):
    """Composition of consumer products in CiExpo-Use"""

    id: int
    """Table primary key"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Registry of Chemicals Identifier"""

    product_name: OptionalNullable[str] = Field(default=UNSET, alias="productName")
    """Product name as reported in source document"""

    clean_min_wf: OptionalNullable[float] = Field(default=UNSET, alias="cleanMinWf")
    """Cleaned minimum weight fraction of chemical in product, where available"""

    clean_central_wf: OptionalNullable[float] = Field(default=UNSET, alias="cleanCentralWf")
    """Cleaned central weight fraction of chemical in product, where available"""

    clean_max_wf: OptionalNullable[float] = Field(default=UNSET, alias="cleanMaxWf")
    """Cleaned maximum weight fraction of chemical in product, where available"""

    puc_kind: OptionalNullable[str] = Field(default=UNSET, alias="pucKind")
    """Product use category kind (e.g., formulation, article, occupation)"""

    general_category: OptionalNullable[str] = Field(default=UNSET, alias="generalCategory")
    """Product use category general category"""

    product_family: OptionalNullable[str] = Field(default=UNSET, alias="productFamily")
    """Product Use category product family"""

    product_type: OptionalNullable[str] = Field(default=UNSET, alias="productType")
    """Product use category product type"""

    upc: OptionalNullable[str] = UNSET
    """Universal Product Code associated with product, where available"""

    component: OptionalNullable[str] = UNSET
    """Product component"""

    function_category: OptionalNullable[str] = Field(default=UNSET, alias="functionCategory")
    """Chemical function category, either OECD harmonized category or custom harmonized category"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""

    puc_classification_method: OptionalNullable[str] = Field(default=UNSET, alias="pucClassificationMethod")
    """Product use category classification method"""

    puc_short: OptionalNullable[str] = Field(default=UNSET, alias="pucShort")
    """Short name for product use category"""

    puc_combined: OptionalNullable[str] = Field(default=UNSET, alias="pucCombined")
    """Combined name for product use category"""


class ProductCompositionResponseDict(TypedDict):
    id: int
    cichem_id: str
    product_name: NotRequired[str | None]
    clean_min_wf: NotRequired[float | None]
    clean_central_wf: NotRequired[float | None]
    clean_max_wf: NotRequired[float | None]
    puc_kind: NotRequired[str | None]
    general_category: NotRequired[str | None]
    product_family: NotRequired[str | None]
    product_type: NotRequired[str | None]
    upc: NotRequired[str | None]
    component: NotRequired[str | None]
    function_category: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
    puc_classification_method: NotRequired[str | None]
    puc_short: NotRequired[str | None]
    puc_combined: NotRequired[str | None]
