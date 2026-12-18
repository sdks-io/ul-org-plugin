from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .product_composition_response import ProductCompositionResponse, ProductCompositionResponseDict


class ProductCompositionFullSearchResponse(SdkBaseModel):
    """Search response wrapper for product compositions"""

    data: Optional[list[ProductCompositionResponse]] = UNSET
    """Product composition records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""


class ProductCompositionFullSearchResponseDict(TypedDict):
    data: NotRequired[list[ProductCompositionResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
