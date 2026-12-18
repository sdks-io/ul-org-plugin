from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class ToxcastArPathwayModelProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_TOXCAST_AR = "cipher-toxcast-ar"

    __str__ = str.__str__


ToxcastArPathwayModelProjectionOrStr: TypeAlias = Annotated[
    ToxcastArPathwayModelProjection | str, open_enum_validator(ToxcastArPathwayModelProjection)
]
