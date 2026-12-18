from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .assessment_cancer_potency import AssessmentCancerPotency, AssessmentCancerPotencyDict


class AssessmentCancerPotencySearchResponse(SdkBaseModel):
    """Search response wrapper for assessment cancer potency projection"""

    data: Optional[list[AssessmentCancerPotency]] = UNSET
    """Combined assessment and in vivo summary records"""

    total: Optional[int] = UNSET
    """Total number of records returned"""

    suggestions: Optional[list[str]] = UNSET
    """Suggestions for alternative queries (empty for valid results)"""

    projection: Literal["assessments-cancer-potency"] = "assessments-cancer-potency"


class AssessmentCancerPotencySearchResponseDict(TypedDict):
    data: NotRequired[list[AssessmentCancerPotencyDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["assessments-cancer-potency"]
