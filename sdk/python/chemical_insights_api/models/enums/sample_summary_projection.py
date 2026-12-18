from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class SampleSummaryProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_SMPL_SMRY_PLOT = "cipher-smpl-smry-plot"

    __str__ = str.__str__


SampleSummaryProjectionOrStr: TypeAlias = Annotated[
    SampleSummaryProjection | str, open_enum_validator(SampleSummaryProjection)
]
