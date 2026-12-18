from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..httr_signature_detail_response import HttrSignatureDetailResponse, HttrSignatureDetailResponseDict
from ..httr_signature_navigator_wrapper_response import (
    HttrSignatureNavigatorWrapperResponse,
    HttrSignatureNavigatorWrapperResponseDict,
)

HttrSignatureProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[HttrSignatureDetailResponse, Tag("detail")]
        | Annotated[HttrSignatureNavigatorWrapperResponse, Tag("cipher-httr-signature")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""HttrSignature item returned by the by-cichem-id endpoints; the projection property selects the variant."""

HttrSignatureProjectionResponseDict: TypeAlias = (
    HttrSignatureDetailResponseDict | HttrSignatureNavigatorWrapperResponseDict
)
