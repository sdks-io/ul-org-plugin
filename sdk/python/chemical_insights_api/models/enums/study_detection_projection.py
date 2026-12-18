from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class StudyDetectionProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_GRP_POP_BY_SOURCE = "cipher-grp-pop-by-source"
    CIPHER_GRP_POP_BY_COUNTRY = "cipher-grp-pop-by-country"

    __str__ = str.__str__


StudyDetectionProjectionOrStr: TypeAlias = Annotated[
    StudyDetectionProjection | str, open_enum_validator(StudyDetectionProjection)
]
