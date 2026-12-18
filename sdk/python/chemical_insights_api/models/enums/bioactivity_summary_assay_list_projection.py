from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class BioactivitySummaryAssayListProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_LST_COV_HISTO = "cipher-lst-cov-histo"
    CIPHER_LST_ACTIVE_HISTO = "cipher-lst-active-histo"

    __str__ = str.__str__


BioactivitySummaryAssayListProjectionOrStr: TypeAlias = Annotated[
    BioactivitySummaryAssayListProjection | str, open_enum_validator(BioactivitySummaryAssayListProjection)
]
