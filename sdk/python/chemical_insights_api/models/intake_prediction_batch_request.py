from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class IntakePredictionBatchRequest(SdkBaseModel):
    """Batch lookup request by CiChem ID"""

    cichem_ids: list[str] = Field(alias="cichemIds")
    """List of CiChem IDs to look up"""


class IntakePredictionBatchRequestDict(TypedDict):
    cichem_ids: list[str]
