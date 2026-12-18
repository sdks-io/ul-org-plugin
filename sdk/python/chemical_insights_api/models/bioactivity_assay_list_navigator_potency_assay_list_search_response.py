from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .bioactivity_assay_list_navigator_potency_assay_list_response import (
    BioactivityAssayListNavigatorPotencyAssayListResponse,
    BioactivityAssayListNavigatorPotencyAssayListResponseDict,
)


class BioactivityAssayListNavigatorPotencyAssayListSearchResponse(SdkBaseModel):
    """Search result wrapper for the cipher-potency-assay-list projection of bioactivity-by-assay-list."""

    data: Optional[list[BioactivityAssayListNavigatorPotencyAssayListResponse]] = UNSET
    """Matching records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Suggested alternative search terms, empty when not applicable"""

    projection: Literal["cipher-potency-assay-list"] = "cipher-potency-assay-list"


class BioactivityAssayListNavigatorPotencyAssayListSearchResponseDict(TypedDict):
    data: NotRequired[list[BioactivityAssayListNavigatorPotencyAssayListResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["cipher-potency-assay-list"]
