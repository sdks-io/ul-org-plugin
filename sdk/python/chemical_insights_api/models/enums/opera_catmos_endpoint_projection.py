from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class OperaCatmosEndpointProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_CATMOS = "cipher-catmos"

    __str__ = str.__str__


OperaCatmosEndpointProjectionOrStr: TypeAlias = Annotated[
    OperaCatmosEndpointProjection | str, open_enum_validator(OperaCatmosEndpointProjection)
]
