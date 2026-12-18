from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class HtppPodProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_POD = "cipher-pod"

    __str__ = str.__str__


HtppPodProjectionOrStr: TypeAlias = Annotated[HtppPodProjection | str, open_enum_validator(HtppPodProjection)]
