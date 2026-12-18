from __future__ import annotations

from pydantic import Field
from typing_extensions import TypedDict

from ..core import SdkBaseModel


class ProductCategoryBatchRequest(SdkBaseModel):
    cichem_ids: list[str] = Field(alias="cichemIds")


class ProductCategoryBatchRequestDict(TypedDict):
    cichem_ids: list[str]
