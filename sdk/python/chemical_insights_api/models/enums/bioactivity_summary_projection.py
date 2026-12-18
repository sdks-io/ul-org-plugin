from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class BioactivitySummaryProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_TA_EXEC_SUM = "cipher-ta-exec-sum"
    CIPHER_ASSAY_SUMMARY = "cipher-assay-summary"

    __str__ = str.__str__


BioactivitySummaryProjectionOrStr: TypeAlias = Annotated[
    BioactivitySummaryProjection | str, open_enum_validator(BioactivitySummaryProjection)
]
