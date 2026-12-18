from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class ChemicalIdentifierProjection(str, Enum):
    FULL = "full"
    HEADER = "header"
    SYNONYMS = "synonyms"

    __str__ = str.__str__


ChemicalIdentifierProjectionOrStr: TypeAlias = Annotated[
    ChemicalIdentifierProjection | str, open_enum_validator(ChemicalIdentifierProjection)
]
