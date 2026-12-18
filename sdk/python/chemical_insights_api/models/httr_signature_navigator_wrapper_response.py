from __future__ import annotations

from typing import Literal

from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .httr_signature_celltype_response import HttrSignatureCelltypeResponse, HttrSignatureCelltypeResponseDict
from .httr_signature_navigator_response import HttrSignatureNavigatorResponse, HttrSignatureNavigatorResponseDict


class HttrSignatureNavigatorWrapperResponse(SdkBaseModel):
    """HTTR signature navigator wrapper response with signatures and celltype data"""

    signatures: Optional[list[HttrSignatureNavigatorResponse]] = UNSET
    """List of signature records"""

    celltype: Optional[list[HttrSignatureCelltypeResponse]] = UNSET
    """List of cell type and treatment condition combinations"""

    projection: Literal["cipher-httr-signature"] = "cipher-httr-signature"


class HttrSignatureNavigatorWrapperResponseDict(TypedDict):
    signatures: NotRequired[list[HttrSignatureNavigatorResponseDict]]
    celltype: NotRequired[list[HttrSignatureCelltypeResponseDict]]
    projection: Literal["cipher-httr-signature"]
