from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel
from .intake_inference_full_response import IntakeInferenceFullResponse, IntakeInferenceFullResponseDict


class IntakeInferenceListResponse(SdkBaseModel):
    """Keyset page of exposure inferences records"""

    data: Optional[list[IntakeInferenceFullResponse]] = UNSET
    total: Optional[int] = UNSET
    """Number of records in this page"""

    suggestions: Optional[list[str]] = UNSET
    limit: Optional[int] = UNSET
    """Effective page limit"""

    next_cursor: OptionalNullable[str] = Field(default=UNSET, alias="nextCursor")
    """Next cursor, or null on the last page"""


class IntakeInferenceListResponseDict(TypedDict):
    data: NotRequired[list[IntakeInferenceFullResponseDict]]
    total: NotRequired[int]
    suggestions: NotRequired[list[str]]
    limit: NotRequired[int]
    next_cursor: NotRequired[str | None]
