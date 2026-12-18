from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..navigator_emission_summary_response import NavigatorEmissionSummaryResponse, NavigatorEmissionSummaryResponseDict
from ..navigator_prod_vol_response import NavigatorProdVolResponse, NavigatorProdVolResponseDict
from ..production_use_detail_response import ProductionUseDetailResponse, ProductionUseDetailResponseDict

ProductionUseProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[ProductionUseDetailResponse, Tag("detail")]
        | Annotated[NavigatorEmissionSummaryResponse, Tag("cipher-emission-summary")]
        | Annotated[NavigatorProdVolResponse, Tag("cipher-prod-vol")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Production use row for search by chemical ID; the projection property selects the variant."""

ProductionUseProjectionResponseDict: TypeAlias = (
    ProductionUseDetailResponseDict | NavigatorEmissionSummaryResponseDict | NavigatorProdVolResponseDict
)
