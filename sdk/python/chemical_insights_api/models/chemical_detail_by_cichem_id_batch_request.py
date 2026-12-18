from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class ChemicalDetailByCichemIdBatchRequest(SdkBaseModel):
    """Batch lookup request by cichem_id"""

    cichem_ids: list[str] = Field(alias="cichemIds")
    """List of cichem_id values (required, non-empty, at most the documented maximum)"""


class ChemicalDetailByCichemIdBatchRequestDict(TypedDict):
    cichem_ids: list[str]
