from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class IntakePredictionListProjection(str, Enum):
    SEEM3_CONSENSUS_HISTO = "seem3-consensus-histo"

    __str__ = str.__str__


IntakePredictionListProjectionOrStr: TypeAlias = Annotated[
    IntakePredictionListProjection | str, open_enum_validator(IntakePredictionListProjection)
]
