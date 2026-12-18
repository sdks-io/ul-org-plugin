from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class AssessmentBatchByCichemIdRequest(SdkBaseModel):
    """Batch lookup request for assessments by cichem_id"""

    cichem_ids: list[str] = Field(alias="cichemIds")
    """List of cichem_id values (required, non-empty)"""


class AssessmentBatchByCichemIdRequestDict(TypedDict):
    cichem_ids: list[str]
