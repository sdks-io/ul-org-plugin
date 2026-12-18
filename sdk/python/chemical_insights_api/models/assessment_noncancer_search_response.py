from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .assessment_noncancer import AssessmentNoncancer, AssessmentNoncancerDict


class AssessmentNoncancerSearchResponse(SdkBaseModel):
    """Search response wrapper for assessment noncancer executive summary projection"""

    data: Optional[list[AssessmentNoncancer]] = UNSET
    """Combined assessment and in vivo summary records"""

    total: Optional[int] = UNSET
    """Total number of records returned"""

    suggestions: Optional[list[str]] = UNSET
    """Suggestions for alternative queries (empty for valid results)"""

    projection: Literal["noncancer-assessments"] = "noncancer-assessments"


class AssessmentNoncancerSearchResponseDict(TypedDict):
    data: NotRequired[list[AssessmentNoncancerDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["noncancer-assessments"]
