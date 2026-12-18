from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .product_category_response import ProductCategoryResponse, ProductCategoryResponseDict


class ProductCategoryFullSearchResponse(SdkBaseModel):
    """Search response wrapper for product categories"""

    data: Optional[list[ProductCategoryResponse]] = UNSET
    """Product category records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""


class ProductCategoryFullSearchResponseDict(TypedDict):
    data: NotRequired[list[ProductCategoryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
