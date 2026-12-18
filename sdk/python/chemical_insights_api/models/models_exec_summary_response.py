from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class ModelsExecSummaryResponse(SdkBaseModel):
    """Executive summary row indicating whether hazard model data is present for a chemical"""

    model_type: Optional[str] = Field(default=UNSET, alias="modelType")
    """Type of model"""

    model: Optional[str] = UNSET
    """Model name"""

    present: Optional[int] = UNSET
    """Presence flag: 1 when model data is present and positive/reliable, 0 otherwise"""


class ModelsExecSummaryResponseDict(TypedDict):
    model_type: NotRequired[str]
    model: NotRequired[str]
    present: NotRequired[int]
