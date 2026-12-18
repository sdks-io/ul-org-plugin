from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class OperaCerappComparaEndpointProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_COMPARA = "cipher-compara"

    __str__ = str.__str__


OperaCerappComparaEndpointProjectionOrStr: TypeAlias = Annotated[
    OperaCerappComparaEndpointProjection | str, open_enum_validator(OperaCerappComparaEndpointProjection)
]
