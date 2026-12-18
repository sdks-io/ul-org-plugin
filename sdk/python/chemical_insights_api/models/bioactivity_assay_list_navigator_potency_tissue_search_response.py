from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .bioactivity_assay_list_navigator_potency_tissue_response import (
    BioactivityAssayListNavigatorPotencyTissueResponse,
    BioactivityAssayListNavigatorPotencyTissueResponseDict,
)


class BioactivityAssayListNavigatorPotencyTissueSearchResponse(SdkBaseModel):
    """Search result wrapper for the cipher-potency-tissue projection of bioactivity-by-assay-list."""

    data: Optional[list[BioactivityAssayListNavigatorPotencyTissueResponse]] = UNSET
    """Matching records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Suggested alternative search terms, empty when not applicable"""

    projection: Literal["cipher-potency-tissue"] = "cipher-potency-tissue"


class BioactivityAssayListNavigatorPotencyTissueSearchResponseDict(TypedDict):
    data: NotRequired[list[BioactivityAssayListNavigatorPotencyTissueResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["cipher-potency-tissue"]
