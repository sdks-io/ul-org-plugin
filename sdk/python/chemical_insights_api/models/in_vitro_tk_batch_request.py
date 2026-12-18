from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class InVitroTkBatchRequest(SdkBaseModel):
    """Batch search request for in vitro TK data by CiChem ID"""

    cichem_ids: list[str] = Field(alias="cichemIds")
    """List of Chemical Insights identifiers to search"""


class InVitroTkBatchRequestDict(TypedDict):
    cichem_ids: list[str]
