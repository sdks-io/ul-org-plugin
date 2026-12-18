from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class HttrSignatureCelltypeResponse(SdkBaseModel):
    """HTTR signature celltype response"""

    cell_type: Optional[str] = Field(default=UNSET, alias="cellType")
    trt_cond: Optional[str] = Field(default=UNSET, alias="trtCond")


class HttrSignatureCelltypeResponseDict(TypedDict):
    cell_type: NotRequired[str]
    trt_cond: NotRequired[str]
