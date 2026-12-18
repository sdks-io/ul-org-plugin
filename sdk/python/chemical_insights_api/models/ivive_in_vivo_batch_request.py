from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class IviveInVivoBatchRequest(SdkBaseModel):
    """Batch search request for in vivo data by CiChem ID"""

    cichem_ids: list[str] = Field(alias="cichemIds")
    """List of Chemical Insights identifiers to search"""


class IviveInVivoBatchRequestDict(TypedDict):
    cichem_ids: list[str]
