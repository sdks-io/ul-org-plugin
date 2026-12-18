from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class HtppCategoryNavigatorResponse(SdkBaseModel):
    """HTPP category aggregation response for navigator"""

    cat_name: Optional[str] = Field(default=UNSET, alias="catName")
    """Category name"""

    trt_cond: Optional[str] = Field(default=UNSET, alias="trtCond")
    """Treatment condition"""


class HtppCategoryNavigatorResponseDict(TypedDict):
    cat_name: NotRequired[str]
    trt_cond: NotRequired[str]
