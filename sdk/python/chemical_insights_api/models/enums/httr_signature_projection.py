from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class HttrSignatureProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_HTTR_SIGNATURE = "cipher-httr-signature"

    __str__ = str.__str__


HttrSignatureProjectionOrStr: TypeAlias = Annotated[
    HttrSignatureProjection | str, open_enum_validator(HttrSignatureProjection)
]
