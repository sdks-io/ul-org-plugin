from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .intake_pathway_full_response import IntakePathwayFullResponse, IntakePathwayFullResponseDict


class IntakePathwayFullSearchResponse(SdkBaseModel):
    """Search response wrapper for Exposure Pathways"""

    data: Optional[list[IntakePathwayFullResponse]] = UNSET
    """Exposure pathway results"""

    total: Optional[int] = UNSET
    """Total number of results"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""


class IntakePathwayFullSearchResponseDict(TypedDict):
    data: NotRequired[list[IntakePathwayFullResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
