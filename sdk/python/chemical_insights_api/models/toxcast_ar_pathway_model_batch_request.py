from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class ToxcastArPathwayModelBatchRequest(SdkBaseModel):
    """Batch lookup request for ToxCast AR pathway model by cichem_id list"""

    cichem_ids: list[str] = Field(alias="cichemIds")
    """List of cichem_id values to look up"""


class ToxcastArPathwayModelBatchRequestDict(TypedDict):
    cichem_ids: list[str]
