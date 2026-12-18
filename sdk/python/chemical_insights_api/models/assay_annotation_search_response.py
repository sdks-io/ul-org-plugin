from __future__ import annotations

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .assay_annotation_summary_response import AssayAnnotationSummaryResponse, AssayAnnotationSummaryResponseDict


class AssayAnnotationSearchResponse(SdkBaseModel):
    """Search response wrapper for assay annotations"""

    data: Optional[list[AssayAnnotationSummaryResponse]] = UNSET
    total: Optional[int] = UNSET
    suggestions: Optional[list[str]] = UNSET


class AssayAnnotationSearchResponseDict(TypedDict):
    data: NotRequired[list[AssayAnnotationSummaryResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
