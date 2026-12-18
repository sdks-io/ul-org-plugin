from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..mc_representative_sample_navigator_mbc_dist_histo_search_response import (
    McRepresentativeSampleNavigatorMbcDistHistoSearchResponse,
    McRepresentativeSampleNavigatorMbcDistHistoSearchResponseDict,
)
from ..mc_representative_sample_search_response import (
    McRepresentativeSampleSearchResponse,
    McRepresentativeSampleSearchResponseDict,
)

McRepresentativeSampleProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[McRepresentativeSampleSearchResponse, Tag("detail")]
        | Annotated[McRepresentativeSampleNavigatorMbcDistHistoSearchResponse, Tag("cipher-mbc-dist-histo")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Response for the mc representative sample endpoint; the projection property selects the variant."""

McRepresentativeSampleProjectionResponseDict: TypeAlias = (
    McRepresentativeSampleSearchResponseDict | McRepresentativeSampleNavigatorMbcDistHistoSearchResponseDict
)
