from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..opera_catmos_endpoint_detail_response import (
    OperaCatmosEndpointDetailResponse,
    OperaCatmosEndpointDetailResponseDict,
)
from ..opera_catmos_endpoint_navigator_response import (
    OperaCatmosEndpointNavigatorResponse,
    OperaCatmosEndpointNavigatorResponseDict,
)

OperaCatmosEndpointProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[OperaCatmosEndpointDetailResponse, Tag("detail")]
        | Annotated[OperaCatmosEndpointNavigatorResponse, Tag("cipher-catmos")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""OperaCatmosEndpoint row returned by the by-cichem-id endpoints; the projection property selects the variant."""

OperaCatmosEndpointProjectionResponseDict: TypeAlias = (
    OperaCatmosEndpointDetailResponseDict | OperaCatmosEndpointNavigatorResponseDict
)
