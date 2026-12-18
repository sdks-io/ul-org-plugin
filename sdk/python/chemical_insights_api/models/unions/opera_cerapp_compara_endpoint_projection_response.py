from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..opera_cerapp_compara_endpoint_detail_response import (
    OperaCerappComparaEndpointDetailResponse,
    OperaCerappComparaEndpointDetailResponseDict,
)
from ..opera_cerapp_compara_endpoint_navigator_response import (
    OperaCerappComparaEndpointNavigatorResponse,
    OperaCerappComparaEndpointNavigatorResponseDict,
)

OperaCerappComparaEndpointProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[OperaCerappComparaEndpointDetailResponse, Tag("detail")]
        | Annotated[OperaCerappComparaEndpointNavigatorResponse, Tag("cipher-compara")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""OperaCerappComparaEndpoint row returned by the by-cichem-id endpoints; the projection property selects the
variant."""

OperaCerappComparaEndpointProjectionResponseDict: TypeAlias = (
    OperaCerappComparaEndpointDetailResponseDict | OperaCerappComparaEndpointNavigatorResponseDict
)
