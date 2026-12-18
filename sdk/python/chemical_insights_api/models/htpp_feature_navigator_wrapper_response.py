from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .htpp_category_navigator_response import HtppCategoryNavigatorResponse, HtppCategoryNavigatorResponseDict
from .htpp_feature_navigator_response import HtppFeatureNavigatorResponse, HtppFeatureNavigatorResponseDict


class HtppFeatureNavigatorWrapperResponse(SdkBaseModel):
    """HTPP feature navigator wrapper response with features and category data"""

    features: Optional[list[HtppFeatureNavigatorResponse]] = UNSET
    """List of HTPP feature records"""

    categories: Optional[list[HtppCategoryNavigatorResponse]] = UNSET
    """List of category and treatment condition combinations"""

    projection: Literal["cipher-htpp-feature"] = "cipher-htpp-feature"


class HtppFeatureNavigatorWrapperResponseDict(TypedDict):
    features: NotRequired[list[HtppFeatureNavigatorResponseDict]]
    categories: NotRequired[list[HtppCategoryNavigatorResponseDict]]
    projection: Literal["cipher-htpp-feature"]
