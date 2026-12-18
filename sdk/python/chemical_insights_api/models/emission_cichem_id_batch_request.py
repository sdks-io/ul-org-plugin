from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class EmissionCichemIdBatchRequest(SdkBaseModel):
    """Batch lookup request by cichem_id list"""

    cichem_ids: list[str] = Field(alias="cichemIds")
    """List of cichem_id values to look up"""


class EmissionCichemIdBatchRequestDict(TypedDict):
    cichem_ids: list[str]
