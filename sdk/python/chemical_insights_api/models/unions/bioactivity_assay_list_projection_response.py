from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..bioactivity_assay_list_navigator_potency_assay_list_search_response import (
    BioactivityAssayListNavigatorPotencyAssayListSearchResponse,
    BioactivityAssayListNavigatorPotencyAssayListSearchResponseDict,
)
from ..bioactivity_assay_list_navigator_potency_tissue_search_response import (
    BioactivityAssayListNavigatorPotencyTissueSearchResponse,
    BioactivityAssayListNavigatorPotencyTissueSearchResponseDict,
)
from ..bioactivity_assay_list_search_response import (
    BioactivityAssayListSearchResponse,
    BioactivityAssayListSearchResponseDict,
)

BioactivityAssayListProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[BioactivityAssayListSearchResponse, Tag("detail")]
        | Annotated[BioactivityAssayListNavigatorPotencyAssayListSearchResponse, Tag("cipher-potency-assay-list")]
        | Annotated[BioactivityAssayListNavigatorPotencyTissueSearchResponse, Tag("cipher-potency-tissue")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Response for the bioactivity by assay list endpoint; the projection property selects the variant."""

BioactivityAssayListProjectionResponseDict: TypeAlias = (
    BioactivityAssayListSearchResponseDict
    | BioactivityAssayListNavigatorPotencyAssayListSearchResponseDict
    | BioactivityAssayListNavigatorPotencyTissueSearchResponseDict
)
