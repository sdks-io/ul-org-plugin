from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class BioactivityProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_POTENCY_DETAILS = "cipher-potency-details"

    __str__ = str.__str__


BioactivityProjectionOrStr: TypeAlias = Annotated[
    BioactivityProjection | str, open_enum_validator(BioactivityProjection)
]
