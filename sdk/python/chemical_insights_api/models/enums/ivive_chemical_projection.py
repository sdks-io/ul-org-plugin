from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class IviveChemicalProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_IVIVE_CHEMICALS = "cipher-ivive-chemicals"

    __str__ = str.__str__


IviveChemicalProjectionOrStr: TypeAlias = Annotated[
    IviveChemicalProjection | str, open_enum_validator(IviveChemicalProjection)
]
