from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .study_detection_detail_response import StudyDetectionDetailResponse, StudyDetectionDetailResponseDict


class StudyDetectionListResponse(SdkBaseModel):
    """Keyset page of study detections records"""

    data: Optional[list[StudyDetectionDetailResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class StudyDetectionListResponseDict(TypedDict):
    data: NotRequired[list[StudyDetectionDetailResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
