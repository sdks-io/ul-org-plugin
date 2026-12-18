from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class HttrPodProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_HTTR_POD = "cipher-httr-pod"

    __str__ = str.__str__


HttrPodProjectionOrStr: TypeAlias = Annotated[HttrPodProjection | str, open_enum_validator(HttrPodProjection)]
