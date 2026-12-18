from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class HtppCategoryBatchRequest(SdkBaseModel):
    """Batch lookup request for HTPP categories by CiChem ID"""

    cichem_ids: list[str] = Field(alias="cichemIds")
    """List of CiChem IDs to look up"""


class HtppCategoryBatchRequestDict(TypedDict):
    cichem_ids: list[str]
