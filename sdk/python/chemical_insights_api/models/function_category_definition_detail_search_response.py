from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .function_category_definition_detail_response import (
    FunctionCategoryDefinitionDetailResponse,
    FunctionCategoryDefinitionDetailResponseDict,
)


class FunctionCategoryDefinitionDetailSearchResponse(SdkBaseModel):
    """Function category definition search results"""

    data: Optional[list[FunctionCategoryDefinitionDetailResponse]] = UNSET
    """List of function category definition records"""

    total: Optional[int] = UNSET
    """Total count of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Search suggestions (currently empty)"""


class FunctionCategoryDefinitionDetailSearchResponseDict(TypedDict):
    data: NotRequired[list[FunctionCategoryDefinitionDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
