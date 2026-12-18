from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class IntakePathwayBatchRequest(SdkBaseModel):
    cichem_ids: list[str] = Field(alias="cichemIds")


class IntakePathwayBatchRequestDict(TypedDict):
    cichem_ids: list[str]
