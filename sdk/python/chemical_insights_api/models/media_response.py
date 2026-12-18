from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class MediaResponse(SdkBaseModel):
    """Media response containing harmonized medium information"""

    harmonized_medium: Optional[str] = Field(default=UNSET, alias="harmonizedMedium")
    """Harmonized medium name"""


class MediaResponseDict(TypedDict):
    harmonized_medium: NotRequired[str]
