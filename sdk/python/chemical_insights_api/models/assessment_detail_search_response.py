from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .assessment_detail import AssessmentDetail, AssessmentDetailDict


class AssessmentDetailSearchResponse(SdkBaseModel):
    """Search response wrapper for assessment detail projection"""

    data: Optional[list[AssessmentDetail]] = UNSET
    """Assessment search results"""

    total: Optional[int] = UNSET
    """Total number of results"""

    suggestions: Optional[list[str]] = UNSET
    """Optional suggestions for related search values"""

    projection: Literal["detail"] = "detail"


class AssessmentDetailSearchResponseDict(TypedDict):
    data: NotRequired[list[AssessmentDetailDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["detail"]
