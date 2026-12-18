from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .assessment_navigator_node import AssessmentNavigatorNode, AssessmentNavigatorNodeDict


class AssessmentNavigatorSearchResponse(SdkBaseModel):
    """Search response wrapper for assessment navigator executive summary"""

    data: Optional[list[AssessmentNavigatorNode]] = UNSET
    """Hierarchical summary nodes"""

    total: Optional[int] = UNSET
    """Total number of nodes in hierarchy"""

    suggestions: Optional[list[str]] = UNSET
    """Suggestions for alternative queries (empty for valid results)"""

    projection: Literal["cipher-exec-summary"] = "cipher-exec-summary"


class AssessmentNavigatorSearchResponseDict(TypedDict):
    data: NotRequired[list[AssessmentNavigatorNodeDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["cipher-exec-summary"]
