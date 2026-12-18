from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class FunctionCategoryDefinitionDetailResponse(SdkBaseModel):
    id: int
    """Table primary key"""

    function_category: OptionalNullable[str] = Field(default=UNSET, alias="functionCategory")
    """Chemical function category, either OECD harmonized category or custom harmonized category"""

    function_category_definition: OptionalNullable[str] = Field(default=UNSET, alias="functionCategoryDefinition")
    """Function category definition"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""


class FunctionCategoryDefinitionDetailResponseDict(TypedDict):
    id: int
    function_category: NotRequired[str | None]
    function_category_definition: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
