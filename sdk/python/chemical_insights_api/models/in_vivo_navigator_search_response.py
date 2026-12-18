from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .in_vivo_navigator_node import InVivoNavigatorNode, InVivoNavigatorNodeDict


class InVivoNavigatorSearchResponse(SdkBaseModel):
    """Search response wrapper for in vivo navigator executive summary"""

    data: Optional[list[InVivoNavigatorNode]] = UNSET
    """Hierarchical summary nodes"""

    total: Optional[int] = UNSET
    """Total number of nodes in hierarchy"""

    suggestions: Optional[list[str]] = UNSET
    """Suggestions for alternative queries (empty for valid results)"""

    projection: Literal["cipher-exec-summary"] = "cipher-exec-summary"


class InVivoNavigatorSearchResponseDict(TypedDict):
    data: NotRequired[list[InVivoNavigatorNodeDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    projection: Literal["cipher-exec-summary"]
