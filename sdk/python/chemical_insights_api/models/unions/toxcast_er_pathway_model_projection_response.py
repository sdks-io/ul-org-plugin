from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..toxcast_er_pathway_model_detail_response import (
    ToxcastErPathwayModelDetailResponse,
    ToxcastErPathwayModelDetailResponseDict,
)
from ..toxcast_er_pathway_model_navigator_response import (
    ToxcastErPathwayModelNavigatorResponse,
    ToxcastErPathwayModelNavigatorResponseDict,
)

ToxcastErPathwayModelProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[ToxcastErPathwayModelDetailResponse, Tag("detail")]
        | Annotated[ToxcastErPathwayModelNavigatorResponse, Tag("cipher-toxcast-er")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""ToxcastErPathwayModel row returned by the by-cichem-id endpoints; the projection property selects the variant."""

ToxcastErPathwayModelProjectionResponseDict: TypeAlias = (
    ToxcastErPathwayModelDetailResponseDict | ToxcastErPathwayModelNavigatorResponseDict
)
