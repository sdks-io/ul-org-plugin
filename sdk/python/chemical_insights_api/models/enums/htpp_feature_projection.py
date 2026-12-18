from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class HtppFeatureProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_HTPP_FEATURE = "cipher-htpp-feature"

    __str__ = str.__str__


HtppFeatureProjectionOrStr: TypeAlias = Annotated[
    HtppFeatureProjection | str, open_enum_validator(HtppFeatureProjection)
]
