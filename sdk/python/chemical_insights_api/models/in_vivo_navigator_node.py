from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class InVivoNavigatorNode(SdkBaseModel):
    """Hierarchical in vivo summary node for navigator visualization"""

    labels: Optional[str] = UNSET
    """Node label (Total, exposure route, or assay family)"""

    n: Optional[float] = UNSET
    """Count of in vivo records at this hierarchy level"""

    parents: Optional[str] = UNSET
    """Parent node label for hierarchical relationship (null for root)"""

    ids: Optional[str] = UNSET
    """Full hierarchical path identifier for unique node identification"""


class InVivoNavigatorNodeDict(TypedDict):
    labels: NotRequired[str]
    n: NotRequired[float]
    parents: NotRequired[str]
    ids: NotRequired[str]
