from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class ChemicalPropertiesProjection(str, Enum):
    CIPHER_CHEM_PROPS = "cipher-chem-props"

    __str__ = str.__str__


ChemicalPropertiesProjectionOrStr: TypeAlias = Annotated[
    ChemicalPropertiesProjection | str, open_enum_validator(ChemicalPropertiesProjection)
]
