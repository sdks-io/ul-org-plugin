from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class ToxcastErPathwayModelBatchRequest(SdkBaseModel):
    """Batch lookup request for ToxCast ER pathway model by cichem_id list"""

    cichem_ids: list[str] = Field(alias="cichemIds")
    """List of cichem_id values to look up"""


class ToxcastErPathwayModelBatchRequestDict(TypedDict):
    cichem_ids: list[str]
