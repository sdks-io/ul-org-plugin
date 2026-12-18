from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..bioactivity_summary_assay_list_navigator_lst_active_histo_search_response import (
    BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse,
    BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseDict,
)
from ..bioactivity_summary_assay_list_navigator_lst_cov_histo_search_response import (
    BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse,
    BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseDict,
)
from ..bioactivity_summary_assay_list_search_response import (
    BioactivitySummaryAssayListSearchResponse,
    BioactivitySummaryAssayListSearchResponseDict,
)

BioactivitySummaryAssayListProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[BioactivitySummaryAssayListSearchResponse, Tag("detail")]
        | Annotated[BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse, Tag("cipher-lst-cov-histo")]
        | Annotated[BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse, Tag("cipher-lst-active-histo")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Response for the bioactivity summary by assay list endpoint; the projection property selects the variant."""

BioactivitySummaryAssayListProjectionResponseDict: TypeAlias = (
    BioactivitySummaryAssayListSearchResponseDict
    | BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseDict
    | BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseDict
)
