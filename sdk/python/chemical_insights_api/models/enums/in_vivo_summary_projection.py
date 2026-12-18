from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class InVivoSummaryProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_EXEC_SUMMARY = "cipher-exec-summary"
    IN_VIVO_HUMAN = "in-vivo-human"
    IN_VIVO_DOSE_RESPONSE = "in-vivo-dose-response"
    IN_VIVO_ENDOCRINE_SCREENING = "in-vivo-endocrine-screening"
    IN_VIVO_MORTALITY_RESPONSE = "in-vivo-mortality-response"

    __str__ = str.__str__


InVivoSummaryProjectionOrStr: TypeAlias = Annotated[
    InVivoSummaryProjection | str, open_enum_validator(InVivoSummaryProjection)
]
