from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class HttrSignatureBatchRequest(SdkBaseModel):
    """Batch lookup request for HTTR signatures by CiChem ID"""

    cichem_ids: list[str] = Field(alias="cichemIds")
    """List of CiChem IDs to look up"""


class HttrSignatureBatchRequestDict(TypedDict):
    cichem_ids: list[str]
