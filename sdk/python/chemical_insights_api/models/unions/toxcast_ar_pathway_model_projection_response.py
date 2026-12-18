from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..toxcast_ar_pathway_model_detail_response import (
    ToxcastArPathwayModelDetailResponse,
    ToxcastArPathwayModelDetailResponseDict,
)
from ..toxcast_ar_pathway_model_navigator_response import (
    ToxcastArPathwayModelNavigatorResponse,
    ToxcastArPathwayModelNavigatorResponseDict,
)

ToxcastArPathwayModelProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[ToxcastArPathwayModelDetailResponse, Tag("detail")]
        | Annotated[ToxcastArPathwayModelNavigatorResponse, Tag("cipher-toxcast-ar")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""ToxcastArPathwayModel row returned by the by-cichem-id endpoints; the projection property selects the variant."""

ToxcastArPathwayModelProjectionResponseDict: TypeAlias = (
    ToxcastArPathwayModelDetailResponseDict | ToxcastArPathwayModelNavigatorResponseDict
)
