from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .htpp_pod_navigator_response import HtppPodNavigatorResponse, HtppPodNavigatorResponseDict
from .httr_pod_navigator_response import HttrPodNavigatorResponse, HttrPodNavigatorResponseDict


class ProfilingPodNavigatorWrapperResponse(SdkBaseModel):
    """POD navigator wrapper response with HTPP and HTTR POD data"""

    httr_pods: Optional[list[HttrPodNavigatorResponse]] = Field(default=UNSET, alias="httrPODs")
    """List of HTTR POD records"""

    htpp_pods: Optional[list[HtppPodNavigatorResponse]] = Field(default=UNSET, alias="htppPODs")
    """List of HTPP POD records"""

    projection: Literal["cipher-pod"] = "cipher-pod"


class ProfilingPodNavigatorWrapperResponseDict(TypedDict):
    httr_pods: NotRequired[list[HttrPodNavigatorResponseDict]]
    htpp_pods: NotRequired[list[HtppPodNavigatorResponseDict]]
    projection: Literal["cipher-pod"]
