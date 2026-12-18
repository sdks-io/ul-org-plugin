from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..httr_pod_detail_response import HttrPodDetailResponse, HttrPodDetailResponseDict
from ..httr_pod_navigator_response import HttrPodNavigatorResponse, HttrPodNavigatorResponseDict

HttrPodProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[HttrPodDetailResponse, Tag("detail")]
        | Annotated[HttrPodNavigatorResponse, Tag("cipher-httr-pod")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""HttrPod item returned by the by-cichem-id endpoints; the projection property selects the variant."""

HttrPodProjectionResponseDict: TypeAlias = HttrPodDetailResponseDict | HttrPodNavigatorResponseDict
