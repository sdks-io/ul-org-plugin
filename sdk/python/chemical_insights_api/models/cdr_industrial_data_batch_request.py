from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class CdrIndustrialDataBatchRequest(SdkBaseModel):
    cichem_ids: list[str] = Field(alias="cichemIds")


class CdrIndustrialDataBatchRequestDict(TypedDict):
    cichem_ids: list[str]
