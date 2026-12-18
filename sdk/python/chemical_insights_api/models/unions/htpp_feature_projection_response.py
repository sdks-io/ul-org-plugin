from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..htpp_feature_detail_response import HtppFeatureDetailResponse, HtppFeatureDetailResponseDict
from ..htpp_feature_navigator_wrapper_response import (
    HtppFeatureNavigatorWrapperResponse,
    HtppFeatureNavigatorWrapperResponseDict,
)

HtppFeatureProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[HtppFeatureDetailResponse, Tag("detail")]
        | Annotated[HtppFeatureNavigatorWrapperResponse, Tag("cipher-htpp-feature")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""HtppFeature item returned by the by-cichem-id endpoints; the projection property selects the variant."""

HtppFeatureProjectionResponseDict: TypeAlias = HtppFeatureDetailResponseDict | HtppFeatureNavigatorWrapperResponseDict
