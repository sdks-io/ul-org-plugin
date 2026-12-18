from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class IntakePredictionLookupProjection(str, Enum):
    DETAIL = "detail"
    SEEM3_CONSENSUS_PATH_TILES = "seem3-consensus-path-tiles"

    __str__ = str.__str__


IntakePredictionLookupProjectionOrStr: TypeAlias = Annotated[
    IntakePredictionLookupProjection | str, open_enum_validator(IntakePredictionLookupProjection)
]
