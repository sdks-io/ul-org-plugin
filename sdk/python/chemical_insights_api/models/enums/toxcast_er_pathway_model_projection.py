from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class ToxcastErPathwayModelProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_TOXCAST_ER = "cipher-toxcast-er"

    __str__ = str.__str__


ToxcastErPathwayModelProjectionOrStr: TypeAlias = Annotated[
    ToxcastErPathwayModelProjection | str, open_enum_validator(ToxcastErPathwayModelProjection)
]
