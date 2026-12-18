from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..bioactivity_summary_cipher_assay_summary_search_response import (
    BioactivitySummaryCipherAssaySummarySearchResponse,
    BioactivitySummaryCipherAssaySummarySearchResponseDict,
)
from ..bioactivity_summary_entry_search_response import (
    BioactivitySummaryEntrySearchResponse,
    BioactivitySummaryEntrySearchResponseDict,
)
from ..bioactivity_summary_navigator_ta_exec_sum_search_response import (
    BioactivitySummaryNavigatorTaExecSumSearchResponse,
    BioactivitySummaryNavigatorTaExecSumSearchResponseDict,
)

BioactivitySummaryProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[BioactivitySummaryEntrySearchResponse, Tag("detail")]
        | Annotated[BioactivitySummaryNavigatorTaExecSumSearchResponse, Tag("cipher-ta-exec-sum")]
        | Annotated[BioactivitySummaryCipherAssaySummarySearchResponse, Tag("cipher-assay-summary")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Response for the bioactivity summary endpoint; the projection property selects the variant."""

BioactivitySummaryProjectionResponseDict: TypeAlias = (
    BioactivitySummaryEntrySearchResponseDict
    | BioactivitySummaryNavigatorTaExecSumSearchResponseDict
    | BioactivitySummaryCipherAssaySummarySearchResponseDict
)
