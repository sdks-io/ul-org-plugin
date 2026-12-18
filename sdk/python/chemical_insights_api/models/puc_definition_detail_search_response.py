from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .puc_definition_detail_response import PucDefinitionDetailResponse, PucDefinitionDetailResponseDict


class PucDefinitionDetailSearchResponse(SdkBaseModel):
    """Search response for PUC definitions"""

    data: Optional[list[PucDefinitionDetailResponse]] = UNSET
    """List of PUC definition records"""

    total: Optional[int] = UNSET
    """Total number of matching records"""

    suggestions: Optional[list[str]] = UNSET
    """Suggested alternatives or corrections"""


class PucDefinitionDetailSearchResponseDict(TypedDict):
    data: NotRequired[list[PucDefinitionDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
