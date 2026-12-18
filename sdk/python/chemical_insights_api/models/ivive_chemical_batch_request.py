from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class IviveChemicalBatchRequest(SdkBaseModel):
    """Batch search request for IVIVE chemicals"""

    cichem_ids: list[str] = Field(alias="cichemIds")
    """List of cichem_id values to search"""


class IviveChemicalBatchRequestDict(TypedDict):
    cichem_ids: list[str]
