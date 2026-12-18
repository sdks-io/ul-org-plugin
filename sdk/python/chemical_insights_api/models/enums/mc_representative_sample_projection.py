from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class McRepresentativeSampleProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_MBC_DIST_HISTO = "cipher-mbc-dist-histo"

    __str__ = str.__str__


McRepresentativeSampleProjectionOrStr: TypeAlias = Annotated[
    McRepresentativeSampleProjection | str, open_enum_validator(McRepresentativeSampleProjection)
]
