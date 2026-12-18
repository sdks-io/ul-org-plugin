from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class CollectionChemicalByCollectionProjection(str, Enum):
    FULL = "full"
    CHEMICALDETAILS = "chemicaldetails"

    __str__ = str.__str__


CollectionChemicalByCollectionProjectionOrStr: TypeAlias = Annotated[
    CollectionChemicalByCollectionProjection | str, open_enum_validator(CollectionChemicalByCollectionProjection)
]
