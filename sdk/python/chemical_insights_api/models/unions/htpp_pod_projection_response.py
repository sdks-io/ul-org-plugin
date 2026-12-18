from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..htpp_pod_detail_response import HtppPodDetailResponse, HtppPodDetailResponseDict
from ..profiling_pod_navigator_wrapper_response import (
    ProfilingPodNavigatorWrapperResponse,
    ProfilingPodNavigatorWrapperResponseDict,
)

HtppPodProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[HtppPodDetailResponse, Tag("detail")]
        | Annotated[ProfilingPodNavigatorWrapperResponse, Tag("cipher-pod")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""HtppPod item returned by the by-cichem-id endpoints; the projection property selects the variant."""

HtppPodProjectionResponseDict: TypeAlias = HtppPodDetailResponseDict | ProfilingPodNavigatorWrapperResponseDict
